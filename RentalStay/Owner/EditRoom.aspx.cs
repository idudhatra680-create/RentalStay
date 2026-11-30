using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace RentalStay.Owner
{
    public partial class EditRoom : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Restrict page access to authenticated users
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            // Validate RoomId parameter from QueryString
            if (Request.QueryString["id"] == null || !int.TryParse(Request.QueryString["id"], out int roomId))
            {
                Response.Redirect("~/Owner/MyRooms.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadRoomDetails(roomId);
                LoadRoomFacilities(roomId);
            }
        }

        /// <summary>
        /// Populates the form controls with the existing room data from SQL Server.
        /// </summary>
        private void LoadRoomDetails(int id)
        {
            int ownerId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Rooms WHERE RoomId = @RoomId AND OwnerId = @OwnerId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RoomId", id);
                    cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                    con.Open();

                    using (SqlDataReader r = cmd.ExecuteReader())
                    {
                        if (r.Read())
                        {
                            txtTitle.Text = r["Title"].ToString();

                            decimal rent = r["PricePerNight"] != DBNull.Value ? Convert.ToDecimal(r["PricePerNight"]) : 0;
                            txtRent.Text = rent.ToString("0");

                            decimal deposit = r["SecurityDeposit"] != DBNull.Value ? Convert.ToDecimal(r["SecurityDeposit"]) : 0;
                            txtDeposit.Text = deposit.ToString("0");

                            txtDescription.Text = r["Description"] != DBNull.Value ? r["Description"].ToString() : "";

                            string fullAddress = r["Address"] != DBNull.Value ? r["Address"].ToString() : "";
                            txtAddress.Text = fullAddress;

                            // Extract locality if address was stored as "Locality, Address"
                            if (fullAddress.Contains(","))
                            {
                                string[] parts = fullAddress.Split(new[] { ',' }, 2);
                                txtLocality.Text = parts[0].Trim();
                            }
                            else
                            {
                                txtLocality.Text = fullAddress;
                            }

                            txtCity.Text = r["City"] != DBNull.Value ? r["City"].ToString() : "";

                            string pincode = r["Pincode"] != DBNull.Value ? r["Pincode"].ToString() : "";
                            txtPincodeBasic.Text = pincode;
                            txtPincodeLocation.Text = pincode;

                            txtSize.Text = r["RoomSize"] != DBNull.Value ? r["RoomSize"].ToString() : "120";

                            // Select matching RoomType from database
                            string roomType = r["RoomType"] != DBNull.Value ? r["RoomType"].ToString() : "";
                            if (ddlRoomType.Items.FindByValue(roomType) != null)
                            {
                                ddlRoomType.SelectedValue = roomType;
                            }

                            // Select matching Floor from database
                            string floor = r["Floor"] != DBNull.Value ? r["Floor"].ToString() : "";
                            if (ddlFloor.Items.FindByValue(floor) != null)
                            {
                                ddlFloor.SelectedValue = floor;
                            }

                            // Bind existing image preview and store raw path in ViewState
                            string rawImgUrl = r["ImageUrl"] != DBNull.Value ? r["ImageUrl"].ToString() : "";
                            ViewState["CurrentImageUrl"] = rawImgUrl;

                            if (!string.IsNullOrEmpty(rawImgUrl))
                            {
                                imgPreview1.ImageUrl = ResolveUrl(rawImgUrl);
                            }
                        }
                        else
                        {
                            Response.Redirect("~/Owner/MyRooms.aspx");
                        }
                    }
                }
            }
        }

        /// <summary>
        /// Loads saved facilities for this room and checks matching checkboxes.
        /// </summary>
        private void LoadRoomFacilities(int roomId)
        {
            // Reset checkboxes before binding
            chkWiFi.Checked = false;
            chkFurnished.Checked = false;
            chkTV.Checked = false;
            chkParking.Checked = false;
            chkAC.Checked = false;
            chkWater.Checked = false;
            chkBathroom.Checked = false;
            chkPowerBackup.Checked = false;

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "SELECT FacilityName FROM RoomFacilities WHERE RoomId = @RoomId";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@RoomId", roomId);
                        con.Open();

                        using (SqlDataReader r = cmd.ExecuteReader())
                        {
                            while (r.Read())
                            {
                                string fac = r["FacilityName"].ToString().Trim();
                                if (fac.Equals("Wi-Fi", StringComparison.OrdinalIgnoreCase)) chkWiFi.Checked = true;
                                else if (fac.Equals("Furnished", StringComparison.OrdinalIgnoreCase)) chkFurnished.Checked = true;
                                else if (fac.Equals("TV", StringComparison.OrdinalIgnoreCase)) chkTV.Checked = true;
                                else if (fac.Equals("Parking", StringComparison.OrdinalIgnoreCase)) chkParking.Checked = true;
                                else if (fac.Equals("Air Conditioner", StringComparison.OrdinalIgnoreCase)) chkAC.Checked = true;
                                else if (fac.Equals("Water Supply", StringComparison.OrdinalIgnoreCase)) chkWater.Checked = true;
                                else if (fac.Equals("Attached Bathroom", StringComparison.OrdinalIgnoreCase)) chkBathroom.Checked = true;
                                else if (fac.Equals("Power Backup", StringComparison.OrdinalIgnoreCase)) chkPowerBackup.Checked = true;
                            }
                        }
                    }
                }
            }
            catch
            {
                // Keep defaults if RoomFacilities table schema differs
            }
        }

        /// <summary>
        /// Updates the modified room details and facilities into SQL Server.
        /// </summary>
        protected void btnUpdateRoom_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                int ownerId = Convert.ToInt32(Session["UserId"]);
                int roomId = Convert.ToInt32(Request.QueryString["id"]);

                string imagePath = ViewState["CurrentImageUrl"] != null && !string.IsNullOrEmpty(ViewState["CurrentImageUrl"].ToString())
                    ? ViewState["CurrentImageUrl"].ToString()
                    : "https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=600&q=80";

                // Process uploaded replacement image if selected
                if (fuEditImages.HasFile)
                {
                    string fileExtension = Path.GetExtension(fuEditImages.FileName).ToLower();
                    if (fileExtension == ".jpg" || fileExtension == ".jpeg" || fileExtension == ".png")
                    {
                        string directoryPath = Server.MapPath("~/Uploads/Rooms/");
                        if (!Directory.Exists(directoryPath))
                        {
                            Directory.CreateDirectory(directoryPath);
                        }

                        string uniqueFileName = "Room_" + DateTime.Now.Ticks + fileExtension;
                        string savePath = Path.Combine(directoryPath, uniqueFileName);
                        fuEditImages.SaveAs(savePath);

                        imagePath = "~/Uploads/Rooms/" + uniqueFileName;
                    }
                }

                string pincode = !string.IsNullOrWhiteSpace(txtPincodeLocation.Text)
                    ? txtPincodeLocation.Text.Trim()
                    : txtPincodeBasic.Text.Trim();

                decimal rentAmount = Convert.ToDecimal(txtRent.Text.Trim());
                decimal securityDeposit = !string.IsNullOrWhiteSpace(txtDeposit.Text) ? Convert.ToDecimal(txtDeposit.Text.Trim()) : 0;
                int roomSize = !string.IsNullOrWhiteSpace(txtSize.Text) ? Convert.ToInt32(txtSize.Text.Trim()) : 120;

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    string updateQuery = @"
                        UPDATE Rooms 
                        SET Title = @Title, 
                            RoomType = @RoomType,
                            Description = @Description, 
                            Address = @Address, 
                            City = @City, 
                            Pincode = @Pincode,
                            Floor = @Floor,
                            RoomSize = @RoomSize,
                            PricePerNight = @PricePerNight, 
                            SecurityDeposit = @SecurityDeposit,
                            ImageUrl = @ImageUrl 
                        WHERE RoomId = @RoomId AND OwnerId = @OwnerId";

                    using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@RoomType", ddlRoomType.SelectedValue);
                        cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                        cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                        cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                        cmd.Parameters.AddWithValue("@Pincode", pincode);
                        cmd.Parameters.AddWithValue("@Floor", ddlFloor.SelectedValue);
                        cmd.Parameters.AddWithValue("@RoomSize", roomSize);
                        cmd.Parameters.AddWithValue("@PricePerNight", rentAmount);
                        cmd.Parameters.AddWithValue("@SecurityDeposit", securityDeposit);
                        cmd.Parameters.AddWithValue("@ImageUrl", imagePath);
                        cmd.Parameters.AddWithValue("@RoomId", roomId);
                        cmd.Parameters.AddWithValue("@OwnerId", ownerId);

                        cmd.ExecuteNonQuery();
                    }

                    // Sync RoomFacilities table
                    try
                    {
                        using (SqlCommand delFac = new SqlCommand("DELETE FROM RoomFacilities WHERE RoomId = @RoomId", con))
                        {
                            delFac.Parameters.AddWithValue("@RoomId", roomId);
                            delFac.ExecuteNonQuery();
                        }

                        List<string> selectedFacilities = new List<string>();
                        if (chkWiFi.Checked) selectedFacilities.Add("Wi-Fi");
                        if (chkFurnished.Checked) selectedFacilities.Add("Furnished");
                        if (chkTV.Checked) selectedFacilities.Add("TV");
                        if (chkParking.Checked) selectedFacilities.Add("Parking");
                        if (chkAC.Checked) selectedFacilities.Add("Air Conditioner");
                        if (chkWater.Checked) selectedFacilities.Add("Water Supply");
                        if (chkBathroom.Checked) selectedFacilities.Add("Attached Bathroom");
                        if (chkPowerBackup.Checked) selectedFacilities.Add("Power Backup");

                        foreach (string facility in selectedFacilities)
                        {
                            using (SqlCommand insFac = new SqlCommand("INSERT INTO RoomFacilities (RoomId, FacilityName) VALUES (@RoomId, @FacilityName)", con))
                            {
                                insFac.Parameters.AddWithValue("@RoomId", roomId);
                                insFac.Parameters.AddWithValue("@FacilityName", facility);
                                insFac.ExecuteNonQuery();
                            }
                        }
                    }
                    catch
                    {
                        // Skip if RoomFacilities table schema differs
                    }
                }

                // Redirect back to My Rooms listing after successful update
                Response.Redirect("~/Owner/MyRooms.aspx");
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "notification-card notif-danger";
                lblAlertMsg.Text = "<i class='fa-solid fa-triangle-exclamation'></i> Error updating room: " + ex.Message;
            }
        }
    }
}
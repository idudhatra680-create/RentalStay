using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace RentalStay.Owner
{
    public partial class AddRoom : System.Web.UI.Page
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
        }

        protected void btnSaveRoom_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                int ownerId = Convert.ToInt32(Session["UserId"]);
                string imagePath = "https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=600&q=80";

                // Process image file upload
                if (fuRoomImages.HasFile)
                {
                    string fileExtension = Path.GetExtension(fuRoomImages.FileName).ToLower();
                    if (fileExtension == ".jpg" || fileExtension == ".jpeg" || fileExtension == ".png")
                    {
                        string directoryPath = Server.MapPath("~/Uploads/Rooms/");
                        if (!Directory.Exists(directoryPath))
                        {
                            Directory.CreateDirectory(directoryPath);
                        }

                        string uniqueFileName = "Room_" + DateTime.Now.Ticks + fileExtension;
                        string savePath = Path.Combine(directoryPath, uniqueFileName);
                        fuRoomImages.SaveAs(savePath);

                        imagePath = "~/Uploads/Rooms/" + uniqueFileName;
                    }
                }

                // Combine locality and address
                string fullAddress = txtAddress.Text.Trim();
                if (!string.IsNullOrEmpty(txtLocality.Text.Trim()))
                {
                    fullAddress = $"{txtLocality.Text.Trim()}, {fullAddress}";
                }

                decimal rentAmount = Convert.ToDecimal(txtRent.Text.Trim());
                decimal securityDeposit = !string.IsNullOrWhiteSpace(txtDeposit.Text) ? Convert.ToDecimal(txtDeposit.Text.Trim()) : 0;
                int roomSize = !string.IsNullOrWhiteSpace(txtSize.Text) ? Convert.ToInt32(txtSize.Text.Trim()) : 120;

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // Insert complete room record and return generated RoomId
                    string insertQuery = @"
                        INSERT INTO Rooms 
                            (OwnerId, Title, RoomType, Description, Address, City, Pincode, Floor, RoomSize, PricePerNight, SecurityDeposit, Status, ImageUrl, CreatedAt) 
                        VALUES 
                            (@OwnerId, @Title, @RoomType, @Description, @Address, @City, @Pincode, @Floor, @RoomSize, @PricePerNight, @SecurityDeposit, @Status, @ImageUrl, GETDATE());
                        SELECT CAST(SCOPE_IDENTITY() AS INT);";

                    int newRoomId = 0;

                    using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                        cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@RoomType", ddlRoomType.SelectedValue);
                        cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                        cmd.Parameters.AddWithValue("@Address", fullAddress);
                        cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                        cmd.Parameters.AddWithValue("@Pincode", txtPincode.Text.Trim());
                        cmd.Parameters.AddWithValue("@Floor", ddlFloor.SelectedValue);
                        cmd.Parameters.AddWithValue("@RoomSize", roomSize);
                        cmd.Parameters.AddWithValue("@PricePerNight", rentAmount);
                        cmd.Parameters.AddWithValue("@SecurityDeposit", securityDeposit);
                        cmd.Parameters.AddWithValue("@Status", "Pending");
                        cmd.Parameters.AddWithValue("@ImageUrl", imagePath);

                        newRoomId = Convert.ToInt32(cmd.ExecuteScalar());
                    }

                    // Save selected facilities into RoomFacilities table
                    if (newRoomId > 0)
                    {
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
                            try
                            {
                                string facQuery = "INSERT INTO RoomFacilities (RoomId, FacilityName) VALUES (@RoomId, @FacilityName)";
                                using (SqlCommand facCmd = new SqlCommand(facQuery, con))
                                {
                                    facCmd.Parameters.AddWithValue("@RoomId", newRoomId);
                                    facCmd.Parameters.AddWithValue("@FacilityName", facility);
                                    facCmd.ExecuteNonQuery();
                                }
                            }
                            catch
                            {
                                // Skip if RoomFacilities column differs
                            }
                        }

                        // Save primary image into RoomImages table
                        try
                        {
                            string imgQuery = "INSERT INTO RoomImages (RoomId, ImageUrl) VALUES (@RoomId, @ImageUrl)";
                            using (SqlCommand imgCmd = new SqlCommand(imgQuery, con))
                            {
                                imgCmd.Parameters.AddWithValue("@RoomId", newRoomId);
                                imgCmd.Parameters.AddWithValue("@ImageUrl", imagePath);
                                imgCmd.ExecuteNonQuery();
                            }
                        }
                        catch
                        {
                            // Skip if RoomImages column differs
                        }
                    }
                }

                // Redirect to My Rooms list upon successful addition
                Response.Redirect("~/Owner/MyRooms.aspx");
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "notification-card notif-danger";
                lblAlertMsg.Text = "<i class='fa-solid fa-triangle-exclamation'></i> Error: " + ex.Message;
            }
        }
    }
}
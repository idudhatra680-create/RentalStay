using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace RentalStay.Owner
{
    public partial class EditRoom : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;
        private int roomId = 1;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Restrict page access to authenticated users
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            // Retrieve RoomId parameter from QueryString
            if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out int rId))
            {
                roomId = rId;
            }

            if (!IsPostBack)
            {
                LoadRoomDetails(roomId);
            }
        }

        /// <summary>
        /// Populates the form controls with the existing room data.
        /// </summary>
        private void LoadRoomDetails(int id)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Rooms WHERE RoomId = @RoomId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RoomId", id);
                    con.Open();

                    using (SqlDataReader r = cmd.ExecuteReader())
                    {
                        if (r.Read())
                        {
                            txtTitle.Text = r["Title"].ToString();
                            txtRent.Text = Convert.ToDecimal(r["PricePerNight"]).ToString("0");
                            txtDeposit.Text = (Convert.ToDecimal(r["PricePerNight"]) * 2).ToString("0");

                            if (r["Description"] != DBNull.Value)
                            {
                                txtDescription.Text = r["Description"].ToString();
                            }

                            if (r["Address"] != DBNull.Value)
                            {
                                txtAddress.Text = r["Address"].ToString();
                            }

                            if (r["City"] != DBNull.Value)
                            {
                                txtCity.Text = r["City"].ToString();
                            }

                            txtLocality.Text = "Koramangala";
                            txtPincodeBasic.Text = "560034";
                            txtPincodeLocation.Text = "560034";
                            txtSize.Text = "120";

                            // Set default DropDown selections if values exist
                            if (ddlRoomType.Items.FindByValue(r["Title"].ToString()) != null)
                            {
                                ddlRoomType.SelectedValue = r["Title"].ToString();
                            }
                            else
                            {
                                ddlRoomType.SelectedIndex = 1;
                            }

                            ddlFloor.SelectedIndex = 3; // 2nd Floor

                            // Bind image preview
                            if (r["ImageUrl"] != DBNull.Value && !string.IsNullOrEmpty(r["ImageUrl"].ToString()))
                            {
                                imgPreview1.ImageUrl = ResolveUrl(r["ImageUrl"].ToString());
                            }
                        }
                    }
                }
            }
        }

        /// <summary>
        /// Updates the modified room details into the database.
        /// </summary>
        protected void btnUpdateRoom_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                string imagePath = imgPreview1.ImageUrl;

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

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string updateQuery = @"UPDATE Rooms 
                                           SET Title = @Title, 
                                               Description = @Description, 
                                               Address = @Address, 
                                               City = @City, 
                                               PricePerNight = @PricePerNight, 
                                               ImageUrl = @ImageUrl 
                                           WHERE RoomId = @RoomId";

                    using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                        cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                        cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                        cmd.Parameters.AddWithValue("@PricePerNight", Convert.ToDecimal(txtRent.Text.Trim()));
                        cmd.Parameters.AddWithValue("@ImageUrl", imagePath);
                        cmd.Parameters.AddWithValue("@RoomId", roomId);

                        con.Open();
                        cmd.ExecuteNonQuery();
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
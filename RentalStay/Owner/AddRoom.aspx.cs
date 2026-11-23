using System;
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
                string imagePath = "https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=600&q=80"; // Default image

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

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string insertQuery = @"INSERT INTO Rooms 
                                            (OwnerId, Title, Description, Address, City, PricePerNight, Status, ImageUrl, CreatedAt) 
                                           VALUES 
                                            (@OwnerId, @Title, @Description, @Address, @City, @PricePerNight, @Status, @ImageUrl, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                        cmd.Parameters.AddWithValue("@Title", txtTitle.Text.Trim());
                        cmd.Parameters.AddWithValue("@Description", txtDescription.Text.Trim());
                        cmd.Parameters.AddWithValue("@Address", fullAddress);
                        cmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                        cmd.Parameters.AddWithValue("@PricePerNight", Convert.ToDecimal(txtRent.Text.Trim()));
                        cmd.Parameters.AddWithValue("@Status", "Available");
                        cmd.Parameters.AddWithValue("@ImageUrl", imagePath);

                        con.Open();
                        cmd.ExecuteNonQuery();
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
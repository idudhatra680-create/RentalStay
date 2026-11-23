using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace RentalStay.Admin
{
    public partial class AdminProfile : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadAdminProfile();
            }
        }

        /// <summary>
        /// Populates admin profile details from the database.
        /// </summary>
        private void LoadAdminProfile()
        {
            int adminId = Session["UserId"] != null ? Convert.ToInt32(Session["UserId"]) : 1;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT FullName, Email, Phone, ProfileImage FROM Users WHERE UserId = @UserId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", adminId);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            txtFullName.Text = reader["FullName"] != DBNull.Value ? reader["FullName"].ToString() : "Admin User";
                            txtEmail.Text = reader["Email"] != DBNull.Value ? reader["Email"].ToString() : "admin@rentmaster.com";
                            txtPhone.Text = reader["Phone"] != DBNull.Value ? reader["Phone"].ToString() : "+91 98756 45831";
                            txtBio.Text = "";

                            string profileImg = reader["ProfileImage"] != DBNull.Value ? reader["ProfileImage"].ToString() : "";
                            if (!string.IsNullOrEmpty(profileImg))
                            {
                                imgAdminAvatar.ImageUrl = ResolveUrl(profileImg);
                            }
                        }
                        else
                        {
                            // Fallback matching Figma design
                            txtFullName.Text = "Admin User";
                            txtEmail.Text = "admin@rentmaster.com";
                            txtPhone.Text = "+91 98756 45831";
                        }
                    }
                }
            }
        }

        /// <summary>
        /// Saves updated personal details and processes avatar image upload.
        /// </summary>
        protected void btnSaveChanges_Click(object sender, EventArgs e)
        {
            try
            {
                int adminId = Session["UserId"] != null ? Convert.ToInt32(Session["UserId"]) : 1;
                string imagePath = imgAdminAvatar.ImageUrl;

                // Handle file upload
                if (fuAdminPhoto.HasFile)
                {
                    string fileExtension = Path.GetExtension(fuAdminPhoto.FileName).ToLower();
                    if (fileExtension == ".jpg" || fileExtension == ".jpeg" || fileExtension == ".png" || fileExtension == ".gif")
                    {
                        string directoryPath = Server.MapPath("~/Uploads/Profiles/");
                        if (!Directory.Exists(directoryPath))
                        {
                            Directory.CreateDirectory(directoryPath);
                        }

                        string uniqueFileName = "Admin_" + adminId + "_" + DateTime.Now.Ticks + fileExtension;
                        string savePath = Path.Combine(directoryPath, uniqueFileName);
                        fuAdminPhoto.SaveAs(savePath);

                        imagePath = "~/Uploads/Profiles/" + uniqueFileName;
                    }
                }

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = @"UPDATE Users 
                                     SET FullName = @FullName, 
                                         Phone = @Phone, 
                                         ProfileImage = @ProfileImage 
                                     WHERE UserId = @UserId";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@ProfileImage", imagePath);
                        cmd.Parameters.AddWithValue("@UserId", adminId);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                // Update session variables
                Session["UserName"] = txtFullName.Text.Trim();

                pnlAlert.Visible = true;
                pnlAlert.CssClass = "notification-card notif-success";
                lblAlertMsg.Text = "<i class='fa-solid fa-circle-check'></i> Profile updated successfully.";

                // Reload fresh details
                LoadAdminProfile();
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "notification-card notif-danger";
                lblAlertMsg.Text = "<i class='fa-solid fa-triangle-exclamation'></i> Error updating profile: " + ex.Message;
            }
        }
    }
}
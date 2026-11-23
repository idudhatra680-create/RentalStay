using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace RentalStay.Owner
{
    public partial class OwnerProfile : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadUserProfile();
            }
        }

        /// <summary>
        /// Populates owner details from the database.
        /// </summary>
        private void LoadUserProfile()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT FullName, Email, Phone, ProfileImage FROM Users WHERE UserId = @UserId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            txtName.Text = reader["FullName"] != DBNull.Value ? reader["FullName"].ToString() : "Rohan Mehta";
                            txtEmail.Text = reader["Email"] != DBNull.Value ? reader["Email"].ToString() : "rohan.mehta@example.com";
                            txtPhone.Text = reader["Phone"] != DBNull.Value ? reader["Phone"].ToString() : "+91 98765 43210";
                            txtCity.Text = "Bangalore";
                            txtState.Text = "Karnataka";
                            txtAbout.Text = "I am a property owner and love providing comfortable and safe spaces for great tenants.";

                            string profileImg = reader["ProfileImage"] != DBNull.Value ? reader["ProfileImage"].ToString() : "";
                            if (!string.IsNullOrEmpty(profileImg))
                            {
                                imgAvatarPreview.ImageUrl = ResolveUrl(profileImg);
                            }
                        }
                    }
                }
            }
        }

        /// <summary>
        /// Saves updated personal details and image upload.
        /// </summary>
        protected void btnSaveChanges_Click(object sender, EventArgs e)
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                string imagePath = imgAvatarPreview.ImageUrl;

                // Handle file upload if new picture selected
                if (fuProfilePhoto.HasFile)
                {
                    string fileExtension = Path.GetExtension(fuProfilePhoto.FileName).ToLower();
                    if (fileExtension == ".jpg" || fileExtension == ".jpeg" || fileExtension == ".png")
                    {
                        string directoryPath = Server.MapPath("~/Uploads/Profiles/");
                        if (!Directory.Exists(directoryPath))
                        {
                            Directory.CreateDirectory(directoryPath);
                        }

                        string uniqueFileName = "Owner_" + userId + "_" + DateTime.Now.Ticks + fileExtension;
                        string savePath = Path.Combine(directoryPath, uniqueFileName);
                        fuProfilePhoto.SaveAs(savePath);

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
                        cmd.Parameters.AddWithValue("@FullName", txtName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@ProfileImage", imagePath);
                        cmd.Parameters.AddWithValue("@UserId", userId);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                // Update session state
                Session["UserName"] = txtName.Text.Trim();

                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert-box alert-success";
                lblAlertMsg.Text = "<i class='fa-solid fa-circle-check'></i> Profile information updated successfully.";

                // Reload profile data
                LoadUserProfile();
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert-box alert-danger";
                lblAlertMsg.Text = "<i class='fa-solid fa-triangle-exclamation'></i> Error updating profile: " + ex.Message;
            }
        }

        /// <summary>
        /// Updates the owner's password.
        /// </summary>
        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserId"]);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "UPDATE Users SET Password = @Password WHERE UserId = @UserId";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Password", txtNewPassword.Text.Trim());
                        cmd.Parameters.AddWithValue("@UserId", userId);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert-box alert-success";
                lblAlertMsg.Text = "<i class='fa-solid fa-circle-check'></i> Password updated successfully.";

                txtCurrentPassword.Text = "";
                txtNewPassword.Text = "";
                txtConfirmPassword.Text = "";
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert-box alert-danger";
                lblAlertMsg.Text = "<i class='fa-solid fa-triangle-exclamation'></i> Error updating password: " + ex.Message;
            }
        }

        protected void btnTabProfile_Click(object sender, EventArgs e)
        {
            btnTabProfile.CssClass = "tab-nav-item active";
            btnTabPassword.CssClass = "tab-nav-item";
            pnlProfileInfo.Visible = true;
            pnlChangePassword.Visible = false;
            pnlAlert.Visible = false;
        }

        protected void btnTabPassword_Click(object sender, EventArgs e)
        {
            btnTabProfile.CssClass = "tab-nav-item";
            btnTabPassword.CssClass = "tab-nav-item active";
            pnlProfileInfo.Visible = false;
            pnlChangePassword.Visible = true;
            pnlAlert.Visible = false;
        }
    }
}
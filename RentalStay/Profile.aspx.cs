using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

namespace RentalStay
{
    public partial class Profile : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Verify user authentication
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadUserProfile();
            }
            else
            {
                // Check if user uploaded a new profile photo
                if (fuProfilePhoto.HasFile)
                {
                    UploadProfilePhoto();
                }
            }
        }

        private void LoadUserProfile()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT FullName, Email, Phone, DateOfBirth, Gender, Occupation, Address, AboutMe FROM Users WHERE UserId = @UserId";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            txtFullName.Text = reader["FullName"] != DBNull.Value ? reader["FullName"].ToString() : "";
                            txtEmail.Text = reader["Email"] != DBNull.Value ? reader["Email"].ToString() : "";
                            txtPhone.Text = reader["Phone"] != DBNull.Value ? reader["Phone"].ToString() : "+91 98765 43210";

                            if (reader["DateOfBirth"] != DBNull.Value)
                            {
                                txtDob.Text = Convert.ToDateTime(reader["DateOfBirth"]).ToString("yyyy-MM-dd");
                            }
                            else
                            {
                                txtDob.Text = "2007-03-15";
                            }

                            if (reader["Gender"] != DBNull.Value && !string.IsNullOrEmpty(reader["Gender"].ToString()))
                            {
                                ddlGender.SelectedValue = reader["Gender"].ToString();
                            }

                            txtOccupation.Text = reader["Occupation"] != DBNull.Value ? reader["Occupation"].ToString() : "Software Developer";
                            txtAddress.Text = reader["Address"] != DBNull.Value ? reader["Address"].ToString() : "Koramangala 4th Block, Bangalore, Karnataka 560034";
                            txtAboutMe.Text = reader["AboutMe"] != DBNull.Value ? reader["AboutMe"].ToString() : "Looking for a comfortable and peaceful place to stay.";
                        }
                    }
                }
            }
        }

        protected void btnSaveChanges_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string updateQuery = @"UPDATE Users 
                                       SET FullName = @FullName, 
                                           Email = @Email, 
                                           Phone = @Phone, 
                                           DateOfBirth = @DateOfBirth, 
                                           Gender = @Gender, 
                                           Occupation = @Occupation, 
                                           Address = @Address, 
                                           AboutMe = @AboutMe 
                                       WHERE UserId = @UserId";

                using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());

                    if (!string.IsNullOrEmpty(txtDob.Text))
                        cmd.Parameters.AddWithValue("@DateOfBirth", Convert.ToDateTime(txtDob.Text));
                    else
                        cmd.Parameters.AddWithValue("@DateOfBirth", DBNull.Value);

                    cmd.Parameters.AddWithValue("@Gender", ddlGender.SelectedValue);
                    cmd.Parameters.AddWithValue("@Occupation", txtOccupation.Text.Trim());
                    cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@AboutMe", txtAboutMe.Text.Trim());

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            // Update session FullName so master page navbar updates immediately
            Session["FullName"] = txtFullName.Text.Trim();

            pnlMsg.Visible = true;
            pnlMsg.CssClass = "alert-msg-box alert-msg-success";
            lblMsgText.Text = "<i class='fa-solid fa-circle-check'></i> Profile information updated successfully!";
        }

        private void UploadProfilePhoto()
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                string fileExt = Path.GetExtension(fuProfilePhoto.FileName).ToLower();

                if (fileExt == ".jpg" || fileExt == ".jpeg" || fileExt == ".png")
                {
                    string folderPath = Server.MapPath("~/Uploads/Profiles/");
                    if (!Directory.Exists(folderPath))
                    {
                        Directory.CreateDirectory(folderPath);
                    }

                    string newFileName = "User_" + userId + "_" + DateTime.Now.Ticks + fileExt;
                    string savePath = Path.Combine(folderPath, newFileName);
                    fuProfilePhoto.SaveAs(savePath);

                    string dbImagePath = "~/Uploads/Profiles/" + newFileName;

                    using (SqlConnection con = new SqlConnection(connStr))
                    {
                        string query = "UPDATE Users SET ProfileImage = @Img WHERE UserId = @UserId";
                        using (SqlCommand cmd = new SqlCommand(query, con))
                        {
                            cmd.Parameters.AddWithValue("@Img", dbImagePath);
                            cmd.Parameters.AddWithValue("@UserId", userId);
                            con.Open();
                            cmd.ExecuteNonQuery();
                        }
                    }

                    // Update active session image
                    Session["ProfileImage"] = dbImagePath;
                    Response.Redirect("Profile.aspx");
                }
            }
            catch (Exception)
            {
                pnlMsg.Visible = true;
                pnlMsg.CssClass = "alert-msg-box alert-msg-error";
                lblMsgText.Text = "<i class='fa-solid fa-triangle-exclamation'></i> Error uploading photo. Please try again.";
            }
        }
    }
}
using System;
using System.Configuration;
using System.Data;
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

        private void LoadUserProfile()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Users WHERE UserId = @UserId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            DataTable schemaTable = reader.GetSchemaTable();

                            txtName.Text = reader["FullName"] != DBNull.Value ? reader["FullName"].ToString() : "";
                            txtEmail.Text = reader["Email"] != DBNull.Value ? reader["Email"].ToString() : "";
                            txtPhone.Text = reader["Phone"] != DBNull.Value ? reader["Phone"].ToString() : "";

                            txtCity.Text = HasColumn(schemaTable, "City") && reader["City"] != DBNull.Value
                                ? reader["City"].ToString()
                                : "Rajkot";

                            txtState.Text = HasColumn(schemaTable, "State") && reader["State"] != DBNull.Value
                                ? reader["State"].ToString()
                                : "Gujarat";

                            txtAbout.Text = HasColumn(schemaTable, "AboutMe") && reader["AboutMe"] != DBNull.Value
                                ? reader["AboutMe"].ToString()
                                : "Property owner providing clean, safe, and comfortable rooms for tenants.";

                            string profileImg = HasColumn(schemaTable, "ProfileImage") && reader["ProfileImage"] != DBNull.Value
                                ? reader["ProfileImage"].ToString().Trim()
                                : "";

                            ViewState["CurrentProfileImage"] = profileImg;

                            if (!string.IsNullOrEmpty(profileImg))
                            {
                                imgAvatarPreview.ImageUrl = ResolveUrl(profileImg);
                            }
                        }
                    }
                }
            }
        }

        protected void btnSaveChanges_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                string imagePath = ViewState["CurrentProfileImage"] != null
                    ? ViewState["CurrentProfileImage"].ToString()
                    : "";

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
                    else
                    {
                        pnlAlert.Visible = true;
                        pnlAlert.CssClass = "alert-box alert-danger";
                        lblAlertMsg.Text = "<i class='fa-solid fa-triangle-exclamation'></i> Please upload a valid JPG or PNG image.";
                        return;
                    }
                }

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    string query = @"
                        UPDATE Users 
                        SET FullName = @FullName, 
                            Phone = @Phone, 
                            ProfileImage = @ProfileImage 
                        WHERE UserId = @UserId";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", txtName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@ProfileImage", string.IsNullOrEmpty(imagePath) ? (object)DBNull.Value : imagePath);
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.ExecuteNonQuery();
                    }

                    try
                    {
                        string optQuery = @"
                            UPDATE Users 
                            SET City = @City, 
                                State = @State, 
                                AboutMe = @AboutMe 
                            WHERE UserId = @UserId";

                        using (SqlCommand optCmd = new SqlCommand(optQuery, con))
                        {
                            optCmd.Parameters.AddWithValue("@City", txtCity.Text.Trim());
                            optCmd.Parameters.AddWithValue("@State", txtState.Text.Trim());
                            optCmd.Parameters.AddWithValue("@AboutMe", txtAbout.Text.Trim());
                            optCmd.Parameters.AddWithValue("@UserId", userId);
                            optCmd.ExecuteNonQuery();
                        }
                    }
                    catch
                    {
                    }
                }

                Session["FullName"] = txtName.Text.Trim();
                Session["UserName"] = txtName.Text.Trim();

                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert-box alert-success";
                lblAlertMsg.Text = "<i class='fa-solid fa-circle-check'></i> Profile information updated successfully.";

                LoadUserProfile();
            }
            catch (Exception ex)
            {
                pnlAlert.Visible = true;
                pnlAlert.CssClass = "alert-box alert-danger";
                lblAlertMsg.Text = "<i class='fa-solid fa-triangle-exclamation'></i> Error updating profile: " + ex.Message;
            }
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            try
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                string currentPass = txtCurrentPassword.Text.Trim();
                string newPass = txtNewPassword.Text.Trim();
                string confirmPass = txtConfirmPassword.Text.Trim();

                if (string.IsNullOrEmpty(currentPass) || string.IsNullOrEmpty(newPass))
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert-box alert-danger";
                    lblAlertMsg.Text = "<i class='fa-solid fa-triangle-exclamation'></i> Please fill all password fields.";
                    return;
                }

                if (newPass.Length < 6)
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert-box alert-danger";
                    lblAlertMsg.Text = "<i class='fa-solid fa-triangle-exclamation'></i> New password must be at least 6 characters long.";
                    return;
                }

                if (newPass != confirmPass)
                {
                    pnlAlert.Visible = true;
                    pnlAlert.CssClass = "alert-box alert-danger";
                    lblAlertMsg.Text = "<i class='fa-solid fa-triangle-exclamation'></i> New password and confirm password do not match.";
                    return;
                }

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    string checkQuery = "SELECT Password FROM Users WHERE UserId = @UserId";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                    {
                        checkCmd.Parameters.AddWithValue("@UserId", userId);
                        object dbPass = checkCmd.ExecuteScalar();

                        if (dbPass == null || dbPass.ToString().Trim() != currentPass)
                        {
                            pnlAlert.Visible = true;
                            pnlAlert.CssClass = "alert-box alert-danger";
                            lblAlertMsg.Text = "<i class='fa-solid fa-triangle-exclamation'></i> Current password is incorrect.";
                            return;
                        }
                    }

                    string updateQuery = "UPDATE Users SET Password = @Password WHERE UserId = @UserId";
                    using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Password", newPass);
                        cmd.Parameters.AddWithValue("@UserId", userId);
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

        private bool HasColumn(DataTable schemaTable, string columnName)
        {
            if (schemaTable == null) return false;
            foreach (DataRow row in schemaTable.Rows)
            {
                if (row["ColumnName"].ToString().Equals(columnName, StringComparison.OrdinalIgnoreCase))
                    return true;
            }
            return false;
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
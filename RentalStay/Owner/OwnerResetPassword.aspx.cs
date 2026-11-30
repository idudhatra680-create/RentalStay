using System;
using System.Configuration;
using System.Data.SqlClient;

namespace RentalStay.Owner
{
    public partial class OwnerResetPassword : System.Web.UI.Page
    {
        // Retrieve SQL Server connection string from Web.config
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Verify Owner session and role authentication
            if (Session["UserId"] == null || Session["Role"]?.ToString() != "Owner")
            {
                Response.Redirect("~/Login.aspx");
                return;
            }
        }

        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            int ownerId = Convert.ToInt32(Session["UserId"]);
            string currentPassword = txtCurrentPassword.Text.Trim();
            string newPassword = txtNewPassword.Text.Trim();

            // Validate minimum password length
            if (newPassword.Length < 6)
            {
                ShowAlert("New password must be at least 6 characters long.", false);
                return;
            }

            // Prevent reusing the exact same password
            if (currentPassword == newPassword)
            {
                ShowAlert("New password cannot be the same as your current password.", false);
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // Step 1: Verify current password for this Owner from Users table
                    string verifyQuery = "SELECT Password FROM Users WHERE UserId = @UserId AND Role = 'Owner'";
                    string dbPassword = string.Empty;

                    using (SqlCommand cmdVerify = new SqlCommand(verifyQuery, con))
                    {
                        cmdVerify.Parameters.AddWithValue("@UserId", ownerId);
                        object result = cmdVerify.ExecuteScalar();

                        if (result == null || result == DBNull.Value)
                        {
                            ShowAlert("Owner account not found.", false);
                            return;
                        }

                        dbPassword = result.ToString().Trim();
                    }

                    // Check if entered current password matches database password
                    if (dbPassword != currentPassword)
                    {
                        ShowAlert("Incorrect current password. Please try again.", false);
                        return;
                    }

                    // Step 2: Update new password in SQL Server
                    string updateQuery = "UPDATE Users SET Password = @NewPassword WHERE UserId = @UserId AND Role = 'Owner'";
                    using (SqlCommand cmdUpdate = new SqlCommand(updateQuery, con))
                    {
                        cmdUpdate.Parameters.AddWithValue("@NewPassword", newPassword);
                        cmdUpdate.Parameters.AddWithValue("@UserId", ownerId);

                        int rowsAffected = cmdUpdate.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            // Clear input fields and show success notification
                            txtCurrentPassword.Text = string.Empty;
                            txtNewPassword.Text = string.Empty;
                            txtConfirmPassword.Text = string.Empty;

                            ShowAlert("Owner password updated successfully!", true);
                        }
                        else
                        {
                            ShowAlert("Failed to update password. Please try again.", false);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Database error: " + ex.Message, false);
            }
        }

        // Helper method to display styled success or error alerts
        private void ShowAlert(string message, bool isSuccess)
        {
            pnlMessage.Visible = true;
            pnlMessage.CssClass = isSuccess ? "alert-box alert-success" : "alert-box alert-danger";
            lblMessage.Text = isSuccess
                ? $"<i class='fa-solid fa-circle-check'></i> {message}"
                : $"<i class='fa-solid fa-circle-exclamation'></i> {message}";
        }
    }
}
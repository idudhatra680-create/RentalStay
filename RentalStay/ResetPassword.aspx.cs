using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing;

namespace RentalStay
{
    public partial class ResetPassword : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Verify email query parameter
                if (Request.QueryString["email"] == null || string.IsNullOrEmpty(Request.QueryString["email"]))
                {
                    Response.Redirect("ForgotPassword.aspx");
                }
            }
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string email = Request.QueryString["email"];
                string newPassword = txtNewPassword.Text.Trim();

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    // Update user password in database
                    string updateQuery = "UPDATE Users SET Password = @Password WHERE Email = @Email";
                    using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Password", newPassword);
                        cmd.Parameters.AddWithValue("@Email", email);

                        con.Open();
                        int rowsUpdated = cmd.ExecuteNonQuery();

                        if (rowsUpdated > 0)
                        {
                            // Password reset successful -> Redirect to Login
                            Response.Redirect("Login.aspx");
                        }
                        else
                        {
                            lblMsg.Visible = true;
                            lblMsg.ForeColor = Color.Red;
                            lblMsg.Text = "Failed to reset password. Please try again.";
                        }
                    }
                }
            }
        }
    }
}
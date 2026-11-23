using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing;

namespace RentalStay
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSendLink_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string email = txtEmail.Text.Trim();

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    // Check if email exists in database
                    string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                    using (SqlCommand cmd = new SqlCommand(checkQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);
                        con.Open();
                        int userCount = (int)cmd.ExecuteScalar();

                        if (userCount > 0)
                        {
                            // In a live project, reset token/email is sent here.
                            // For academic project flow, redirect directly to ResetPassword page with QueryString
                            Response.Redirect("ResetPassword.aspx?email=" + Server.UrlEncode(email));
                        }
                        else
                        {
                            lblMsg.Visible = true;
                            lblMsg.ForeColor = Color.Red;
                            lblMsg.Text = "No registered account found with this email address.";
                        }
                    }
                }
            }
        }
    }
}
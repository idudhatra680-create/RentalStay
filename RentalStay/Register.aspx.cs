using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing;

namespace RentalStay
{
    public partial class Register : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string fullName = txtFullName.Text.Trim();
                string email = txtEmail.Text.Trim();
                string phone = txtPhone.Text.Trim();
                string password = txtPassword.Text.Trim();
                string role = hfRole.Value;

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    // Check if email already exists
                    string checkQuery = "SELECT COUNT(*) FROM Users WHERE Email = @Email";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                    {
                        checkCmd.Parameters.AddWithValue("@Email", email);
                        con.Open();
                        int count = (int)checkCmd.ExecuteScalar();

                        if (count > 0)
                        {
                            lblMsg.Visible = true;
                            lblMsg.ForeColor = Color.Red;
                            lblMsg.Text = "This email address is already registered!";
                            con.Close();
                            return;
                        }
                    }

                    // Insert new record
                    string insertQuery = "INSERT INTO Users (FullName, Email, Phone, Password, Role) VALUES (@FullName, @Email, @Phone, @Password, @Role)";
                    using (SqlCommand insertCmd = new SqlCommand(insertQuery, con))
                    {
                        insertCmd.Parameters.AddWithValue("@FullName", fullName);
                        insertCmd.Parameters.AddWithValue("@Email", email);
                        insertCmd.Parameters.AddWithValue("@Phone", phone);
                        insertCmd.Parameters.AddWithValue("@Password", password);
                        insertCmd.Parameters.AddWithValue("@Role", role);

                        int rowsAffected = insertCmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            // Success - Redirect to Login
                            Response.Redirect("Login.aspx?registered=true");
                        }
                        else
                        {
                            lblMsg.Visible = true;
                            lblMsg.ForeColor = Color.Red;
                            lblMsg.Text = "Registration failed! Please try again.";
                        }
                    }
                }
            }
        }
    }
}
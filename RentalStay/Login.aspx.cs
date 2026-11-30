using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing;

namespace RentalStay
{
    public partial class Login : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["registered"] == "true")
                {
                    lblMsg.Visible = true;
                    lblMsg.ForeColor = Color.ForestGreen;
                    lblMsg.Text = "Account created successfully! Please login.";
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string email = txtEmail.Text.Trim();
                string password = txtPassword.Text.Trim();
                string selectedRole = hfRole.Value; // Selected Role (User, Owner, Admin)

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    // Check credentials matching Email, Password, and Role
                    string query = "SELECT UserId, FullName, Role FROM Users WHERE Email = @Email AND Password = @Password AND Role = @Role";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Password", password);
                        cmd.Parameters.AddWithValue("@Role", selectedRole);

                        con.Open();
                        SqlDataReader reader = cmd.ExecuteReader();

                        if (reader.Read())
                        {
                            // Syllabus Unit 8: State Management (Session variables)
                            Session["UserId"] = reader["UserId"].ToString();
                            Session["FullName"] = reader["FullName"].ToString();
                            Session["Role"] = reader["Role"].ToString();

                            // Redirect according to user role
                            if (selectedRole == "Admin")
                            {
                                Response.Redirect("~/Admin/AdminDashboard.aspx");
                            }
                            else if (selectedRole == "Owner")
                            {
                                Response.Redirect("~/Owner/OwnerDashboard.aspx");
                            }
                            else
                            {
                                Response.Redirect("UserDashboard.aspx");
                            }
                        }
                        else
                        {
                            lblMsg.Visible = true;
                            lblMsg.ForeColor = Color.Red;
                            lblMsg.Text = "Invalid email, password, or role selected!";
                        }
                    }
                }
            }
        }
    }
}
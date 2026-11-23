using System;
using System.Configuration;
using System.Data.SqlClient;

namespace RentalStay.Owner
{
    public partial class OwnerMaster : System.Web.UI.MasterPage
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Har page load vakhate fresh user image read kare
            LoadOwnerHeaderInfo();
        }

        private void LoadOwnerHeaderInfo()
        {
            if (Session["UserId"] != null)
            {
                int userId = Convert.ToInt32(Session["UserId"]);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "SELECT FullName, ProfileImage FROM Users WHERE UserId = @UserId";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                string fullName = reader["FullName"] != DBNull.Value ? reader["FullName"].ToString().Trim() : "Owner";
                                lblOwnerName.Text = fullName;

                                string profileImg = reader["ProfileImage"] != DBNull.Value ? reader["ProfileImage"].ToString().Trim() : "";

                                // Jo image path valid hoy to image show kare
                                if (!string.IsNullOrEmpty(profileImg))
                                {
                                    imgOwnerPhoto.ImageUrl = ResolveUrl(profileImg);
                                    imgOwnerPhoto.Visible = true;
                                    pnlInitialAvatar.Visible = false;
                                }
                                else
                                {
                                    lblInitial.Text = !string.IsNullOrEmpty(fullName) ? fullName.Substring(0, 1).ToUpper() : "O";
                                    pnlInitialAvatar.Visible = true;
                                    imgOwnerPhoto.Visible = false;
                                }
                            }
                        }
                    }
                }
            }
            else
            {
                lblOwnerName.Text = "Owner";
                lblInitial.Text = "O";
                pnlInitialAvatar.Visible = true;
                imgOwnerPhoto.Visible = false;
            }
        }

        public string IsActivePage(string pageName)
        {
            string currentPath = Request.Url.AbsolutePath;
            return currentPath.EndsWith(pageName, StringComparison.OrdinalIgnoreCase) ? "active" : "";
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }
    }
}
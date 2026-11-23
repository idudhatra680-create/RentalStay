using System;
using System.Configuration;
using System.Data.SqlClient;

namespace RentalStay.Admin
{
    public partial class AdminMaster : System.Web.UI.MasterPage
    {
        // Read database connection string from Web.config
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Only execute during first page load, avoid redundant DB queries on PostBack
            if (!IsPostBack)
            {
                LoadAdminHeaderInfo();
            }
        }

        /// <summary>
        /// Loads administrator name and avatar dynamically from database or fallback session.
        /// </summary>
        private void LoadAdminHeaderInfo()
        {
            // Fallback to Admin UserId = 1 if session is not yet set
            int userId = Session["UserId"] != null ? Convert.ToInt32(Session["UserId"]) : 1;

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    // Fetch full name and profile image for the administrator
                    string query = "SELECT FullName, ProfileImage FROM Users WHERE UserId = @UserId";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        con.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Set administrator name
                                string fullName = reader["FullName"] != DBNull.Value ? reader["FullName"].ToString().Trim() : "Admin";
                                lblAdminName.Text = fullName;

                                // Set profile picture or initial letter avatar
                                string profileImg = reader["ProfileImage"] != DBNull.Value ? reader["ProfileImage"].ToString().Trim() : "";

                                if (!string.IsNullOrEmpty(profileImg))
                                {
                                    imgAdminPhoto.ImageUrl = ResolveUrl(profileImg);
                                    imgAdminPhoto.Visible = true;
                                    pnlInitialAvatar.Visible = false;
                                }
                                else
                                {
                                    lblInitial.Text = !string.IsNullOrEmpty(fullName) ? fullName.Substring(0, 1).ToUpper() : "A";
                                    pnlInitialAvatar.Visible = true;
                                    imgAdminPhoto.Visible = false;
                                }
                            }
                        }
                    }
                }
            }
            catch
            {
                // Fallback graceful degradation if database is temporarily unavailable
                lblAdminName.Text = "Admin User";
                lblInitial.Text = "A";
                pnlInitialAvatar.Visible = true;
                imgAdminPhoto.Visible = false;
            }
        }

        /// <summary>
        /// Checks whether the current URL matches the menu target to apply active highlight styling.
        /// </summary>
        public string IsActivePage(string pageName)
        {
            string currentPath = Request.Url.AbsolutePath;
            return currentPath.EndsWith(pageName, StringComparison.OrdinalIgnoreCase) ? "active" : "";
        }

        /// <summary>
        /// Handles logout button click, terminates session, and routes back to login.
        /// </summary>
        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }
    }
}
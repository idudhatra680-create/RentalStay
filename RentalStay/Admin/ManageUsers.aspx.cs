using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace RentalStay.Admin
{
    public partial class ManageUsers : System.Web.UI.Page
    {
        // Read database connection string from Web.config
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                EnsureSeedUsersExist();
                LoadUsersList();
            }
        }

        /// <summary>
        /// Inserts initial seed data into Users table if no records exist besides system admin.
        /// </summary>
        private void EnsureSeedUsersExist()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();
                    string checkQuery = "SELECT COUNT(*) FROM Users WHERE Role <> 'Admin'";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                    {
                        int count = Convert.ToInt32(checkCmd.ExecuteScalar());
                        if (count == 0)
                        {
                            string insertQuery = @"
                                IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'priya.sharma@example.com')
                                    INSERT INTO Users (FullName, Email, Password, Phone, Role, Status, ProfileImage, CreatedAt)
                                    VALUES ('Priya Sharma', 'priya.sharma@example.com', 'user123', '+91 98765 43211', 'User', 'Active', 'https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=100&q=80', '2024-05-25');

                                IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'amit.verma@example.com')
                                    INSERT INTO Users (FullName, Email, Password, Phone, Role, Status, ProfileImage, CreatedAt)
                                    VALUES ('Amit Verma', 'amit.verma@example.com', 'user123', '+91 91234 56789', 'User', 'Active', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=100&q=80', '2024-05-22');

                                IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'rohan.mehta@example.com')
                                    INSERT INTO Users (FullName, Email, Password, Phone, Role, Status, ProfileImage, CreatedAt)
                                    VALUES ('Rohan Mehta', 'rohan.mehta@example.com', 'owner123', '+91 98765 43210', 'Owner', 'Active', 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=100&q=80', '2024-05-20');

                                IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'neha.singh@example.com')
                                    INSERT INTO Users (FullName, Email, Password, Phone, Role, Status, ProfileImage, CreatedAt)
                                    VALUES ('Neha Singh', 'neha.singh@example.com', 'owner123', '+91 99876 54321', 'Owner', 'Inactive', 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=100&q=80', '2024-05-18');

                                IF NOT EXISTS (SELECT 1 FROM Users WHERE Email = 'kavita.joshi@example.com')
                                    INSERT INTO Users (FullName, Email, Password, Phone, Role, Status, ProfileImage, CreatedAt)
                                    VALUES ('Kavita Joshi', 'kavita.joshi@example.com', 'user123', '+91 90909 09090', 'User', 'Active', 'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=100&q=80', '2024-05-15');
                            ";

                            using (SqlCommand insCmd = new SqlCommand(insertQuery, con))
                            {
                                insCmd.ExecuteNonQuery();
                            }
                        }
                    }
                }
            }
            catch
            {
                // Silently bypass
            }
        }

        /// <summary>
        /// Retrieves all non-admin users (both Users and Owners) from the database.
        /// </summary>
        private void LoadUsersList()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT 
                                    UserId, 
                                    FullName, 
                                    Email, 
                                    ISNULL(Phone, '-') AS Phone, 
                                    ISNULL(Role, 'User') AS Role, 
                                    ISNULL(Status, 'Active') AS Status,
                                    ProfileImage,
                                    ISNULL(CreatedAt, GETDATE()) AS CreatedAt
                                 FROM Users
                                 WHERE Role <> 'Admin'
                                 ORDER BY UserId DESC";

                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    try
                    {
                        da.Fill(dt);
                    }
                    catch
                    {
                        // Handle read exception
                    }

                    if (dt.Rows.Count > 0)
                    {
                        pnlNoUsers.Visible = false;
                        rptUsers.Visible = true;
                        rptUsers.DataSource = dt;
                        rptUsers.DataBind();
                    }
                    else
                    {
                        rptUsers.Visible = false;
                        pnlNoUsers.Visible = true;
                    }
                }
            }
        }

        /// <summary>
        /// Generates avatar HTML: displays image tag if image URL exists, otherwise generates colored circle with first letter.
        /// </summary>
        public string GetUserAvatarHtml(object imgObj, object nameObj)
        {
            string imgUrl = imgObj != null && imgObj != DBNull.Value ? imgObj.ToString().Trim() : "";
            string name = nameObj != null && nameObj != DBNull.Value ? nameObj.ToString().Trim() : "U";

            if (!string.IsNullOrEmpty(imgUrl))
            {
                return $"<img src='{ResolveUrl(imgUrl)}' alt='{name}' class='user-avatar-circle' />";
            }
            else
            {
                string firstLetter = !string.IsNullOrEmpty(name) ? name.Substring(0, 1).ToUpper() : "U";
                return $"<div class='user-avatar-initial'>{firstLetter}</div>";
            }
        }

        /// <summary>
        /// Handles Deactivate and Activate toggle commands immediately in the database.
        /// </summary>
        protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "ToggleStatus")
            {
                string[] parts = e.CommandArgument.ToString().Split(';');
                int userId = Convert.ToInt32(parts[0]);
                string currentStatus = parts[1];
                string newStatus = currentStatus.Equals("Active", StringComparison.OrdinalIgnoreCase) ? "Inactive" : "Active";

                try
                {
                    using (SqlConnection con = new SqlConnection(connStr))
                    {
                        string updateQuery = "UPDATE Users SET Status = @Status WHERE UserId = @UserId";
                        using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                        {
                            cmd.Parameters.Add("@Status", SqlDbType.NVarChar, 20).Value = newStatus;
                            cmd.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;

                            con.Open();
                            cmd.ExecuteNonQuery();
                        }
                    }

                    pnlStatusMsg.Visible = true;
                    pnlStatusMsg.CssClass = "alert-box alert-success";
                    lblStatusMsg.Text = $"Status updated to <strong>{newStatus}</strong> successfully.";
                }
                catch (Exception ex)
                {
                    pnlStatusMsg.Visible = true;
                    pnlStatusMsg.CssClass = "alert-box alert-error";
                    lblStatusMsg.Text = "Error updating status: " + ex.Message;
                }

                // Immediately reload the grid
                LoadUsersList();
            }
        }

        /// <summary>
        /// Saves newly created user or updates an existing record with server-side validations.
        /// </summary>
        protected void btnSaveUserModal_Click(object sender, EventArgs e)
        {
            int userId = 0;
            if (!string.IsNullOrEmpty(Request.Form["hfUserId"]))
            {
                int.TryParse(Request.Form["hfUserId"], out userId);
            }

            string fullName = txtModalFullName.Text.Trim();
            string email = txtModalEmail.Text.Trim();
            string phone = txtModalPhone.Text.Trim();
            string role = !string.IsNullOrEmpty(Request.Form["ddlUserRole"]) ? Request.Form["ddlUserRole"] : "User";

            // Server-side validation
            if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(phone))
            {
                pnlStatusMsg.Visible = true;
                pnlStatusMsg.CssClass = "alert-box alert-error";
                lblStatusMsg.Text = "All fields (Full Name, Email, Phone) are required.";
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // Check if email already belongs to another user
                    string checkEmailSql = "SELECT COUNT(*) FROM Users WHERE Email = @Email AND UserId <> @UserId";
                    using (SqlCommand checkCmd = new SqlCommand(checkEmailSql, con))
                    {
                        checkCmd.Parameters.Add("@Email", SqlDbType.NVarChar, 150).Value = email;
                        checkCmd.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;

                        int exists = Convert.ToInt32(checkCmd.ExecuteScalar());
                        if (exists > 0)
                        {
                            pnlStatusMsg.Visible = true;
                            pnlStatusMsg.CssClass = "alert-box alert-error";
                            lblStatusMsg.Text = $"The email <strong>{email}</strong> is already registered to another account.";
                            return;
                        }
                    }

                    // UPDATE if existing user, otherwise INSERT
                    // Note: ProfileImage is set to NULL for new users so the first letter avatar appears dynamically
                    string sql = userId > 0
                        ? @"UPDATE Users 
                            SET FullName = @FullName, Email = @Email, Phone = @Phone, Role = @Role 
                            WHERE UserId = @UserId"
                        : @"INSERT INTO Users (FullName, Email, Phone, Role, Status, Password, ProfileImage, CreatedAt) 
                            VALUES (@FullName, @Email, @Phone, @Role, 'Active', '123456', NULL, GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(sql, con))
                    {
                        cmd.Parameters.Add("@FullName", SqlDbType.NVarChar, 150).Value = fullName;
                        cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 150).Value = email;
                        cmd.Parameters.Add("@Phone", SqlDbType.NVarChar, 25).Value = phone;
                        cmd.Parameters.Add("@Role", SqlDbType.NVarChar, 20).Value = role;

                        if (userId > 0)
                        {
                            cmd.Parameters.Add("@UserId", SqlDbType.Int).Value = userId;
                        }

                        cmd.ExecuteNonQuery();
                    }
                }

                pnlStatusMsg.Visible = true;
                pnlStatusMsg.CssClass = "alert-box alert-success";
                lblStatusMsg.Text = userId > 0 ? "User updated successfully." : "New user created successfully.";
            }
            catch (Exception ex)
            {
                pnlStatusMsg.Visible = true;
                pnlStatusMsg.CssClass = "alert-box alert-error";
                lblStatusMsg.Text = "Database Error: " + ex.Message;
            }

            // Reload table
            LoadUsersList();
        }
    }
}
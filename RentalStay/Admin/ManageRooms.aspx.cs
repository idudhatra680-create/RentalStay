using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace RentalStay.Admin
{
    public partial class ManageRooms : System.Web.UI.Page
    {
        // Read database connection string from Web.config
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadRoomsList();
            }
        }

        /// <summary>
        /// Retrieves all room fields required for both the grid view and the details modal dialog.
        /// </summary>
        private void LoadRoomsList()
        {
            string searchTerm = txtSearchRooms.Text.Trim();
            string statusFilter = ddlStatusFilter.SelectedValue;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT 
                                    r.RoomId, 
                                    r.Title, 
                                    ISNULL(u.FullName, 'Owner') AS OwnerName, 
                                    ISNULL(r.Address, 'Bangalore') AS Address, 
                                    ISNULL(r.Address, 'Bangalore') AS Location, 
                                    ISNULL(r.City, 'Bangalore') AS City,
                                    ISNULL(r.Pincode, '') AS Pincode,
                                    ISNULL(r.RoomType, 'Single Room') AS RoomType,
                                    ISNULL(r.Floor, '1st Floor') AS Floor,
                                    r.PricePerNight, 
                                    ISNULL(r.SecurityDeposit, 0) AS SecurityDeposit,
                                    ISNULL(r.Status, 'Pending') AS Status,
                                    r.ImageUrl,
                                    ISNULL(r.RoomType, '1 Bed') + ' • ' + ISNULL(r.Floor, '1st Floor') + ' • ' + CAST(ISNULL(r.RoomSize, 120) AS NVARCHAR(20)) + ' sq.ft' AS RoomSpecs,
                                    ISNULL(r.CreatedAt, GETDATE()) AS CreatedAt
                                 FROM Rooms r
                                 LEFT JOIN Users u ON r.OwnerId = u.UserId
                                 WHERE 1=1";

                if (!string.IsNullOrEmpty(searchTerm))
                {
                    query += " AND (r.Title LIKE @Search OR u.FullName LIKE @Search OR r.Address LIKE @Search)";
                }

                if (!statusFilter.Equals("All", StringComparison.OrdinalIgnoreCase))
                {
                    query += " AND r.Status = @Status";
                }

                query += " ORDER BY r.RoomId DESC";

                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    if (!string.IsNullOrEmpty(searchTerm))
                    {
                        da.SelectCommand.Parameters.Add("@Search", SqlDbType.NVarChar, 100).Value = "%" + searchTerm + "%";
                    }
                    if (!statusFilter.Equals("All", StringComparison.OrdinalIgnoreCase))
                    {
                        da.SelectCommand.Parameters.Add("@Status", SqlDbType.NVarChar, 30).Value = statusFilter;
                    }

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
                        pnlNoRooms.Visible = false;
                        rptAdminRooms.Visible = true;
                        rptAdminRooms.DataSource = dt;
                        rptAdminRooms.DataBind();
                    }
                    else
                    {
                        rptAdminRooms.Visible = false;
                        pnlNoRooms.Visible = true;
                    }
                }
            }
        }

        /// <summary>
        /// Renders room thumbnail image or a styled letter badge if no image URL is assigned.
        /// </summary>
        public string GetRoomThumbnailHtml(object imgObj, object titleObj)
        {
            string imgUrl = imgObj != null && imgObj != DBNull.Value ? imgObj.ToString().Trim() : "";
            string title = titleObj != null && titleObj != DBNull.Value ? titleObj.ToString().Trim() : "R";

            if (!string.IsNullOrEmpty(imgUrl))
            {
                return $"<img src='{ResolveUrl(imgUrl)}' alt='{title}' class='room-thumb-img' />";
            }
            else
            {
                string firstLetter = !string.IsNullOrEmpty(title) ? title.Substring(0, 1).ToUpper() : "R";
                return $"<div class='room-thumb-initial'>{firstLetter}</div>";
            }
        }

        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadRoomsList();
        }

        /// <summary>
        /// Handles Approve and Reject actions directly in SQL Server.
        /// </summary>
        protected void rptAdminRooms_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int roomId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ApproveRoom")
            {
                UpdateRoomStatus(roomId, "Approved");
            }
            else if (e.CommandName == "RejectRoom")
            {
                UpdateRoomStatus(roomId, "Rejected");
            }
        }

        /// <summary>
        /// Updates the status of a room to Approved or Rejected in the database.
        /// </summary>
        private void UpdateRoomStatus(int roomId, string newStatus)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string updateQuery = "UPDATE Rooms SET Status = @Status WHERE RoomId = @RoomId";
                    using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.Add("@Status", SqlDbType.NVarChar, 30).Value = newStatus;
                        cmd.Parameters.Add("@RoomId", SqlDbType.Int).Value = roomId;

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                pnlStatusMsg.Visible = true;
                pnlStatusMsg.CssClass = newStatus == "Approved" ? "alert-box alert-success" : "alert-box alert-error";
                lblStatusMsg.Text = $"Room #{roomId} marked as <strong>{newStatus}</strong> successfully.";
            }
            catch (Exception ex)
            {
                pnlStatusMsg.Visible = true;
                pnlStatusMsg.CssClass = "alert-box alert-error";
                lblStatusMsg.Text = "Error updating status: " + ex.Message;
            }

            LoadRoomsList();
        }

        /// <summary>
        /// Handles room deletion across cascade-related tables safely.
        /// </summary>
        protected void btnConfirmRemove_Click(object sender, EventArgs e)
        {
            int roomId = 0;
            if (!string.IsNullOrEmpty(Request.Form["hfRoomIdToDelete"]))
            {
                int.TryParse(Request.Form["hfRoomIdToDelete"], out roomId);
            }

            if (roomId > 0)
            {
                try
                {
                    using (SqlConnection con = new SqlConnection(connStr))
                    {
                        con.Open();

                        // Cascading deletion
                        string deleteQuery = @"
                            DELETE FROM Bookings WHERE RoomId = @RoomId;
                            DELETE FROM RoomImages WHERE RoomId = @RoomId;
                            DELETE FROM RoomFacilities WHERE RoomId = @RoomId;
                            DELETE FROM Rooms WHERE RoomId = @RoomId;";

                        using (SqlCommand cmd = new SqlCommand(deleteQuery, con))
                        {
                            cmd.Parameters.Add("@RoomId", SqlDbType.Int).Value = roomId;
                            cmd.ExecuteNonQuery();
                        }
                    }

                    pnlStatusMsg.Visible = true;
                    pnlStatusMsg.CssClass = "alert-box alert-success";
                    lblStatusMsg.Text = $"Room #{roomId} removed successfully.";
                }
                catch (Exception ex)
                {
                    pnlStatusMsg.Visible = true;
                    pnlStatusMsg.CssClass = "alert-box alert-error";
                    lblStatusMsg.Text = "Error deleting room: " + ex.Message;
                }

                LoadRoomsList();
            }
        }

        /// <summary>
        /// Resolves CSS styling classes for the status badges.
        /// </summary>
        public string GetStatusClass(string status)
        {
            switch (status.ToLower())
            {
                case "approved":
                    return "status-approved";
                case "pending":
                    return "status-pending";
                default:
                    return "status-rejected";
            }
        }
    }
}
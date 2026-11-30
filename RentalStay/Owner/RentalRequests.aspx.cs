using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace RentalStay.Owner
{
    public partial class RentalRequests : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        // Public properties accessible directly in .aspx markup
        public string CurrentStatus { get; set; } = "All";
        public int CountAll { get; set; } = 0;
        public int CountPending { get; set; } = 0;
        public int CountApproved { get; set; } = 0;
        public int CountRejected { get; set; } = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (Request.QueryString["status"] != null)
            {
                CurrentStatus = Request.QueryString["status"];
            }

            if (!IsPostBack)
            {
                LoadRequestsData(CurrentStatus);
            }
        }

        /// <summary>
        /// Retrieves dynamic counts and filtered rental requests strictly for the logged-in owner.
        /// </summary>
        private void LoadRequestsData(string statusFilter)
        {
            int ownerId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Fetch dynamic counts for logged-in owner's rooms
                string countQuery = @"
                    SELECT 
                        COUNT(*) AS TotalCount,
                        SUM(CASE WHEN b.BookingStatus IN ('Pending', 'Upcoming') THEN 1 ELSE 0 END) AS PendingCount,
                        SUM(CASE WHEN b.BookingStatus IN ('Approved', 'Ongoing', 'Completed') THEN 1 ELSE 0 END) AS ApprovedCount,
                        SUM(CASE WHEN b.BookingStatus IN ('Rejected', 'Cancelled') THEN 1 ELSE 0 END) AS RejectedCount
                    FROM Bookings b
                    INNER JOIN Rooms r ON b.RoomId = r.RoomId
                    WHERE r.OwnerId = @OwnerId";

                using (SqlCommand cmdCount = new SqlCommand(countQuery, con))
                {
                    cmdCount.Parameters.AddWithValue("@OwnerId", ownerId);
                    con.Open();

                    using (SqlDataReader reader = cmdCount.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            CountAll = reader["TotalCount"] != DBNull.Value ? Convert.ToInt32(reader["TotalCount"]) : 0;
                            CountPending = reader["PendingCount"] != DBNull.Value ? Convert.ToInt32(reader["PendingCount"]) : 0;
                            CountApproved = reader["ApprovedCount"] != DBNull.Value ? Convert.ToInt32(reader["ApprovedCount"]) : 0;
                            CountRejected = reader["RejectedCount"] != DBNull.Value ? Convert.ToInt32(reader["RejectedCount"]) : 0;
                        }
                    }
                }

                // Query filtered rental requests for logged-in owner's rooms
                string dataQuery = @"
                    SELECT 
                        b.BookingId, 
                        b.RoomId, 
                        ISNULL(b.FullName, ISNULL(u.FullName, 'Tenant')) AS FullName, 
                        ISNULL(b.Email, ISNULL(u.Email, '')) AS Email, 
                        ISNULL(b.Phone, ISNULL(u.Phone, '')) AS Phone, 
                        ISNULL(b.MoveInDate, GETDATE()) AS MoveInDate, 
                        ISNULL(b.BookingStatus, 'Pending') AS BookingStatus, 
                        ISNULL(b.CreatedAt, GETDATE()) AS CreatedAt,
                        r.Title AS RoomTitle,
                        CASE 
                            WHEN u.ProfileImage IS NOT NULL AND LTRIM(RTRIM(u.ProfileImage)) <> '' THEN u.ProfileImage
                            ELSE 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=120&q=80'
                        END AS UserImage
                    FROM Bookings b
                    INNER JOIN Rooms r ON b.RoomId = r.RoomId
                    LEFT JOIN Users u ON b.UserId = u.UserId
                    WHERE r.OwnerId = @OwnerId";

                if (!statusFilter.Equals("All", StringComparison.OrdinalIgnoreCase))
                {
                    if (statusFilter.Equals("Pending", StringComparison.OrdinalIgnoreCase))
                        dataQuery += " AND b.BookingStatus IN ('Pending', 'Upcoming')";
                    else if (statusFilter.Equals("Approved", StringComparison.OrdinalIgnoreCase))
                        dataQuery += " AND b.BookingStatus IN ('Approved', 'Ongoing', 'Completed')";
                    else if (statusFilter.Equals("Rejected", StringComparison.OrdinalIgnoreCase))
                        dataQuery += " AND b.BookingStatus IN ('Rejected', 'Cancelled')";
                    else
                        dataQuery += " AND b.BookingStatus = @Status";
                }

                dataQuery += " ORDER BY b.BookingId DESC";

                using (SqlDataAdapter da = new SqlDataAdapter(dataQuery, con))
                {
                    da.SelectCommand.Parameters.AddWithValue("@OwnerId", ownerId);

                    if (!statusFilter.Equals("All", StringComparison.OrdinalIgnoreCase) &&
                        !statusFilter.Equals("Pending", StringComparison.OrdinalIgnoreCase) &&
                        !statusFilter.Equals("Approved", StringComparison.OrdinalIgnoreCase) &&
                        !statusFilter.Equals("Rejected", StringComparison.OrdinalIgnoreCase))
                    {
                        da.SelectCommand.Parameters.AddWithValue("@Status", statusFilter);
                    }

                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        pnlNoRequests.Visible = false;
                        rptRentalRequests.Visible = true;
                        rptRentalRequests.DataSource = dt;
                        rptRentalRequests.DataBind();
                    }
                    else
                    {
                        rptRentalRequests.Visible = false;
                        pnlNoRequests.Visible = true;
                    }
                }
            }
        }

        protected void rptRentalRequests_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int bookingId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ApproveRequest")
            {
                UpdateBookingStatus(bookingId, "Approved");
            }
            else if (e.CommandName == "RejectRequest")
            {
                UpdateBookingStatus(bookingId, "Rejected");
            }

            Response.Redirect("~/Owner/RentalRequests.aspx?status=" + CurrentStatus);
        }

        /// <summary>
        /// Updates booking status strictly for bookings on the logged-in owner's rooms.
        /// </summary>
        private void UpdateBookingStatus(int bookingId, string newStatus)
        {
            int ownerId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    UPDATE b
                    SET b.BookingStatus = @Status
                    FROM Bookings b
                    INNER JOIN Rooms r ON b.RoomId = r.RoomId
                    WHERE b.BookingId = @BookingId AND r.OwnerId = @OwnerId;";

                if (newStatus == "Approved")
                {
                    query += @"
                    UPDATE r
                    SET r.Status = 'Occupied'
                    FROM Rooms r
                    INNER JOIN Bookings b ON r.RoomId = b.RoomId
                    WHERE b.BookingId = @BookingId AND r.OwnerId = @OwnerId;";
                }

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@BookingId", bookingId);
                    cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }

        public string GetTabClass(string tabName)
        {
            return "tab-pill" + (CurrentStatus.Equals(tabName, StringComparison.OrdinalIgnoreCase) ? " active" : "");
        }

        public string GetStatusBannerClass(string status)
        {
            if (string.IsNullOrEmpty(status))
                return "status-banner-pending";

            switch (status.ToLower())
            {
                case "approved":
                case "ongoing":
                case "completed":
                    return "status-banner-approved";
                case "rejected":
                case "cancelled":
                    return "status-banner-rejected";
                default:
                    return "status-banner-pending";
            }
        }
    }
}
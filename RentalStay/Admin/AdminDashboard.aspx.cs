using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace RentalStay.Admin
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        // Read database connection string from Web.config
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SetCurrentDateRangeBadge();
                LoadDashboardStatistics();
                LoadRecentBookings();
                LoadRecentRoomRequests();
            }
        }

        /// <summary>
        /// Displays the current active calendar week in the header badge.
        /// </summary>
        private void SetCurrentDateRangeBadge()
        {
            DateTime startOfWeek = DateTime.Today.AddDays(-(int)DateTime.Today.DayOfWeek + (int)DayOfWeek.Monday);
            DateTime endOfWeek = startOfWeek.AddDays(6);
            lblDateRange.Text = $"{startOfWeek:MMM dd, yyyy} - {endOfWeek:MMM dd, yyyy}";
        }

        /// <summary>
        /// Executes aggregation count queries on Users, Rooms, and Bookings tables.
        /// </summary>
        private void LoadDashboardStatistics()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT 
                                    (SELECT COUNT(*) FROM Users WHERE Role = 'User') AS TotalUsers,
                                    (SELECT COUNT(*) FROM Users WHERE Role = 'Owner') AS TotalOwners,
                                    (SELECT COUNT(*) FROM Rooms) AS TotalRooms,
                                    (SELECT COUNT(*) FROM Bookings) AS TotalBookings";

                try
                {
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        con.Open();
                        using (SqlDataReader r = cmd.ExecuteReader())
                        {
                            if (r.Read())
                            {
                                int users = r["TotalUsers"] != DBNull.Value ? Convert.ToInt32(r["TotalUsers"]) : 0;
                                int owners = r["TotalOwners"] != DBNull.Value ? Convert.ToInt32(r["TotalOwners"]) : 0;
                                int rooms = r["TotalRooms"] != DBNull.Value ? Convert.ToInt32(r["TotalRooms"]) : 0;
                                int bookings = r["TotalBookings"] != DBNull.Value ? Convert.ToInt32(r["TotalBookings"]) : 0;

                                lblTotalUsers.Text = users.ToString("N0");
                                lblTotalOwners.Text = owners.ToString("N0");
                                lblTotalRooms.Text = rooms.ToString("N0");
                                lblTotalBookings.Text = bookings.ToString("N0");
                            }
                        }
                    }
                }
                catch
                {
                    // Graceful fallback to 0 in case of DB read error
                    lblTotalUsers.Text = "0";
                    lblTotalOwners.Text = "0";
                    lblTotalRooms.Text = "0";
                    lblTotalBookings.Text = "0";
                }
            }
        }

        /// <summary>
        /// Retrieves the latest 3 rental booking records joined with Room titles.
        /// </summary>
        private void LoadRecentBookings()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT TOP 3 
                                    b.BookingId,
                                    b.RoomId,
                                    r.Title, 
                                    b.FullName AS TenantName, 
                                    ISNULL(r.ImageUrl, 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=150&q=80') AS ImageUrl,
                                    ISNULL(b.BookingStatus, 'Confirmed') AS BookingStatus,
                                    ISNULL(b.CreatedAt, GETDATE()) AS CreatedAt
                                 FROM Bookings b
                                 INNER JOIN Rooms r ON b.RoomId = r.RoomId
                                 ORDER BY b.BookingId DESC";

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
                        pnlNoBookings.Visible = false;
                        rptRecentBookings.Visible = true;
                        rptRecentBookings.DataSource = dt;
                        rptRecentBookings.DataBind();
                    }
                    else
                    {
                        rptRecentBookings.Visible = false;
                        pnlNoBookings.Visible = true;
                    }
                }
            }
        }

        /// <summary>
        /// Retrieves the latest 3 room submission verification requests.
        /// </summary>
        private void LoadRecentRoomRequests()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT TOP 3 
                                    r.RoomId,
                                    r.Title, 
                                    ISNULL(u.FullName, 'Owner') AS OwnerName, 
                                    ISNULL(r.ImageUrl, 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=150&q=80') AS ImageUrl,
                                    ISNULL(r.Status, 'Pending') AS Status,
                                    ISNULL(r.CreatedAt, GETDATE()) AS CreatedAt
                                 FROM Rooms r
                                 LEFT JOIN Users u ON r.OwnerId = u.UserId
                                 ORDER BY r.RoomId DESC";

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
                        pnlNoRequests.Visible = false;
                        rptRecentRoomRequests.Visible = true;
                        rptRecentRoomRequests.DataSource = dt;
                        rptRecentRoomRequests.DataBind();
                    }
                    else
                    {
                        rptRecentRoomRequests.Visible = false;
                        pnlNoRequests.Visible = true;
                    }
                }
            }
        }

        /// <summary>
        /// Resolves CSS styling classes for booking status badges.
        /// </summary>
        public string GetBookingStatusBadgeClass(string status)
        {
            switch (status.ToLower())
            {
                case "upcoming":
                case "confirmed":
                case "approved":
                case "ongoing":
                    return "badge-confirmed";
                case "pending":
                    return "badge-pending";
                default:
                    return "badge-cancelled";
            }
        }

        /// <summary>
        /// Resolves CSS styling classes for room verification status badges.
        /// </summary>
        public string GetRoomStatusBadgeClass(string status)
        {
            switch (status.ToLower())
            {
                case "approved":
                    return "badge-approved";
                case "pending":
                    return "badge-pending";
                default:
                    return "badge-rejected";
            }
        }
    }
}
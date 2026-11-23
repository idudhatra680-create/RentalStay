using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace RentalStay.Admin
{
    public partial class ManageBookings : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        public string CurrentStatus { get; set; } = "All";
        public int CountAll { get; set; } = 0;
        public int CountUpcoming { get; set; } = 0;
        public int CountOngoing { get; set; } = 0;
        public int CountCompleted { get; set; } = 0;
        public int CountCancelled { get; set; } = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["status"] != null)
            {
                CurrentStatus = Request.QueryString["status"];
            }

            if (!IsPostBack)
            {
                LoadBookingsData();
            }
        }

        private void LoadBookingsData()
        {
            string sortOption = ddlSortFilter.SelectedValue;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Tab Counts
                string countQuery = @"SELECT 
                                        COUNT(*) AS TotalCount,
                                        SUM(CASE WHEN BookingStatus = 'Upcoming' THEN 1 ELSE 0 END) AS UpcomingCount,
                                        SUM(CASE WHEN BookingStatus = 'Ongoing' OR BookingStatus = 'Approved' THEN 1 ELSE 0 END) AS OngoingCount,
                                        SUM(CASE WHEN BookingStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedCount,
                                        SUM(CASE WHEN BookingStatus = 'Cancelled' OR BookingStatus = 'Rejected' THEN 1 ELSE 0 END) AS CancelledCount
                                      FROM Bookings";

                try
                {
                    using (SqlCommand cmdCount = new SqlCommand(countQuery, con))
                    {
                        con.Open();
                        using (SqlDataReader r = cmdCount.ExecuteReader())
                        {
                            if (r.Read() && r["TotalCount"] != DBNull.Value)
                            {
                                CountAll = Convert.ToInt32(r["TotalCount"]);
                                CountUpcoming = r["UpcomingCount"] != DBNull.Value ? Convert.ToInt32(r["UpcomingCount"]) : 0;
                                CountOngoing = r["OngoingCount"] != DBNull.Value ? Convert.ToInt32(r["OngoingCount"]) : 0;
                                CountCompleted = r["CompletedCount"] != DBNull.Value ? Convert.ToInt32(r["CompletedCount"]) : 0;
                                CountCancelled = r["CancelledCount"] != DBNull.Value ? Convert.ToInt32(r["CancelledCount"]) : 0;
                            }
                        }
                    }
                }
                catch
                {
                    CountAll = 0;
                }

                // Grid Data Query with Users Table Joined for Tenant ProfileImage
                string query = @"SELECT 
                                    b.BookingId, 
                                    b.RoomId, 
                                    b.FullName, 
                                    b.Email, 
                                    b.Phone, 
                                    u.ProfileImage AS TenantImage,
                                    ISNULL(b.CreatedAt, GETDATE()) AS CreatedAt,
                                    ISNULL(b.MoveInDate, GETDATE()) AS StartDate,
                                    DATEADD(month, 1, ISNULL(b.MoveInDate, GETDATE())) AS EndDate,
                                    CASE 
                                        WHEN b.BookingStatus = 'Approved' THEN 'Ongoing'
                                        WHEN b.BookingStatus = 'Rejected' THEN 'Cancelled'
                                        ELSE b.BookingStatus 
                                    END AS BookingStatus,
                                    ISNULL(r.Title, 'Room #' + CAST(b.RoomId AS NVARCHAR(20))) AS RoomTitle, 
                                    ISNULL(r.Address, 'Bangalore') AS Address, 
                                    ISNULL(r.PricePerNight, 0) AS PricePerNight
                                 FROM Bookings b
                                 LEFT JOIN Rooms r ON b.RoomId = r.RoomId
                                 LEFT JOIN Users u ON b.UserId = u.UserId OR b.Email = u.Email
                                 WHERE 1=1";

                if (!CurrentStatus.Equals("All", StringComparison.OrdinalIgnoreCase))
                {
                    if (CurrentStatus.Equals("Ongoing", StringComparison.OrdinalIgnoreCase))
                        query += " AND (b.BookingStatus = 'Ongoing' OR b.BookingStatus = 'Approved')";
                    else if (CurrentStatus.Equals("Cancelled", StringComparison.OrdinalIgnoreCase))
                        query += " AND (b.BookingStatus = 'Cancelled' OR b.BookingStatus = 'Rejected')";
                    else
                        query += " AND b.BookingStatus = @Status";
                }

                if (sortOption == "Newest") query += " ORDER BY b.BookingId DESC";
                else if (sortOption == "Oldest") query += " ORDER BY b.BookingId ASC";
                else if (sortOption == "RentHigh") query += " ORDER BY r.PricePerNight DESC";
                else if (sortOption == "RentLow") query += " ORDER BY r.PricePerNight ASC";
                else query += " ORDER BY b.BookingId DESC";

                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    if (!CurrentStatus.Equals("All", StringComparison.OrdinalIgnoreCase) &&
                        !CurrentStatus.Equals("Ongoing", StringComparison.OrdinalIgnoreCase) &&
                        !CurrentStatus.Equals("Cancelled", StringComparison.OrdinalIgnoreCase))
                    {
                        da.SelectCommand.Parameters.Add("@Status", SqlDbType.NVarChar, 30).Value = CurrentStatus;
                    }

                    DataTable dt = new DataTable();
                    try
                    {
                        da.Fill(dt);
                    }
                    catch
                    {
                        // Handle DB exception
                    }

                    if (dt.Rows.Count > 0)
                    {
                        pnlNoBookings.Visible = false;
                        rptBookings.Visible = true;
                        rptBookings.DataSource = dt;
                        rptBookings.DataBind();
                    }
                    else
                    {
                        rptBookings.Visible = false;
                        pnlNoBookings.Visible = true;
                    }
                }
            }
        }

        /// <summary>
        /// Displays uploaded ProfileImage if available; otherwise displays first-letter circle avatar.
        /// </summary>
        public string GetTenantAvatarHtml(object imgObj, object nameObj)
        {
            string imgUrl = imgObj != null && imgObj != DBNull.Value ? imgObj.ToString().Trim() : "";
            string name = nameObj != null && nameObj != DBNull.Value ? nameObj.ToString().Trim() : "T";
            string firstLetter = !string.IsNullOrEmpty(name) ? name.Substring(0, 1).ToUpper() : "T";

            if (!string.IsNullOrEmpty(imgUrl))
            {
                string resolvedPath = (imgUrl.StartsWith("http://", StringComparison.OrdinalIgnoreCase) || imgUrl.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
                    ? imgUrl
                    : ResolveUrl(imgUrl);

                return $"<img src='{resolvedPath}' alt='{name}' class='tenant-avatar-circle' onerror=\"this.outerHTML='<div class=\\'tenant-avatar-initial\\'>{firstLetter}</div>';\" />";
            }
            else
            {
                return $"<div class='tenant-avatar-initial'>{firstLetter}</div>";
            }
        }

        protected void ddlSortFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadBookingsData();
        }

        public string GetTabClass(string tabName)
        {
            return "tab-filter-btn" + (CurrentStatus.Equals(tabName, StringComparison.OrdinalIgnoreCase) ? " active" : "");
        }

        public string GetStatusBadgeClass(string status)
        {
            switch (status.ToLower())
            {
                case "upcoming":
                    return "status-upcoming";
                case "ongoing":
                case "approved":
                    return "status-ongoing";
                case "completed":
                    return "status-completed";
                default:
                    return "status-cancelled";
            }
        }
    }
}
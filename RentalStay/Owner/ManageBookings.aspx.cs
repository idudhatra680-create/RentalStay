using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace RentalStay.Owner
{
    public partial class ManageBookings : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadStats();
                LoadBookings();
            }
        }

        /// <summary>
        /// Loads dynamic summary statistic counters strictly for the logged-in owner.
        /// </summary>
        private void LoadStats()
        {
            int ownerId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT 
                        COUNT(*) AS TotalBookings,
                        SUM(CASE WHEN b.BookingStatus IN ('Approved', 'Active', 'Ongoing') THEN 1 ELSE 0 END) AS ActiveStays,
                        SUM(CASE WHEN b.BookingStatus = 'Completed' THEN 1 ELSE 0 END) AS CompletedStays,
                        ISNULL(SUM(CASE WHEN b.BookingStatus IN ('Approved', 'Active', 'Ongoing', 'Completed') THEN r.PricePerNight ELSE 0 END), 0) AS TotalRevenue
                    FROM Bookings b
                    INNER JOIN Rooms r ON b.RoomId = r.RoomId
                    WHERE r.OwnerId = @OwnerId";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            int total = reader["TotalBookings"] != DBNull.Value ? Convert.ToInt32(reader["TotalBookings"]) : 0;
                            int active = reader["ActiveStays"] != DBNull.Value ? Convert.ToInt32(reader["ActiveStays"]) : 0;
                            int completed = reader["CompletedStays"] != DBNull.Value ? Convert.ToInt32(reader["CompletedStays"]) : 0;
                            decimal revenue = reader["TotalRevenue"] != DBNull.Value ? Convert.ToDecimal(reader["TotalRevenue"]) : 0;

                            lblTotalBookings.Text = total.ToString();
                            lblActiveStays.Text = active.ToString();
                            lblCompletedStays.Text = completed.ToString();
                            lblTotalRevenue.Text = revenue.ToString("N0");
                        }
                    }
                }
            }
        }

        /// <summary>
        /// Populates the bookings list for the logged-in owner with keyword search and status filters.
        /// </summary>
        private void LoadBookings()
        {
            int ownerId = Convert.ToInt32(Session["UserId"]);
            string keyword = txtSearch.Text.Trim();
            string status = ddlStatusFilter.SelectedValue;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT 
                        b.BookingId, 
                        b.RoomId, 
                        ISNULL(b.FullName, ISNULL(u.FullName, 'Tenant')) AS FullName, 
                        ISNULL(b.Email, ISNULL(u.Email, '')) AS Email, 
                        ISNULL(b.Phone, ISNULL(u.Phone, '')) AS Phone, 
                        ISNULL(b.MoveInDate, GETDATE()) AS MoveInDate, 
                        CASE 
                            WHEN b.BookingStatus IN ('Approved', 'Ongoing') THEN 'Active'
                            WHEN b.BookingStatus = 'Rejected' THEN 'Cancelled'
                            ELSE ISNULL(b.BookingStatus, 'Pending')
                        END AS BookingStatus,
                        r.Title AS RoomTitle, 
                        ISNULL(r.Address, '') AS Address, 
                        ISNULL(r.PricePerNight, 0) AS PricePerNight,
                        CASE 
                            WHEN u.ProfileImage IS NOT NULL AND LTRIM(RTRIM(u.ProfileImage)) <> '' THEN u.ProfileImage
                            ELSE 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=120&q=80'
                        END AS TenantImage
                    FROM Bookings b
                    INNER JOIN Rooms r ON b.RoomId = r.RoomId
                    LEFT JOIN Users u ON b.UserId = u.UserId
                    WHERE r.OwnerId = @OwnerId";

                if (!string.IsNullOrEmpty(keyword))
                {
                    query += " AND (b.FullName LIKE @Keyword OR b.Email LIKE @Keyword OR r.Title LIKE @Keyword)";
                }

                if (status != "All")
                {
                    if (status == "Active")
                        query += " AND b.BookingStatus IN ('Active', 'Approved', 'Ongoing')";
                    else if (status == "Cancelled")
                        query += " AND b.BookingStatus IN ('Cancelled', 'Rejected')";
                    else
                        query += " AND b.BookingStatus = @Status";
                }

                query += " ORDER BY b.BookingId DESC";

                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    da.SelectCommand.Parameters.AddWithValue("@OwnerId", ownerId);

                    if (!string.IsNullOrEmpty(keyword))
                    {
                        da.SelectCommand.Parameters.AddWithValue("@Keyword", "%" + keyword + "%");
                    }
                    if (status != "All" && status != "Active" && status != "Cancelled")
                    {
                        da.SelectCommand.Parameters.AddWithValue("@Status", status);
                    }

                    DataTable dt = new DataTable();
                    da.Fill(dt);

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

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadBookings();
        }

        /// <summary>
        /// Marks an active stay as Completed and makes the room available again.
        /// </summary>
        protected void rptBookings_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "CompleteStay")
            {
                int bookingId = Convert.ToInt32(e.CommandArgument);
                int ownerId = Convert.ToInt32(Session["UserId"]);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string updateQuery = @"
                        UPDATE b
                        SET b.BookingStatus = 'Completed'
                        FROM Bookings b
                        INNER JOIN Rooms r ON b.RoomId = r.RoomId
                        WHERE b.BookingId = @BookingId AND r.OwnerId = @OwnerId;

                        UPDATE r
                        SET r.Status = 'Approved'
                        FROM Rooms r
                        INNER JOIN Bookings b ON r.RoomId = b.RoomId
                        WHERE b.BookingId = @BookingId AND r.OwnerId = @OwnerId;";

                    using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@BookingId", bookingId);
                        cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                LoadStats();
                LoadBookings();
            }
        }

        /// <summary>
        /// Resolves CSS styling classes for the status badge pills.
        /// </summary>
        public string GetStatusClass(string status)
        {
            switch (status.ToLower())
            {
                case "active":
                case "approved":
                case "ongoing":
                    return "status-active";
                case "completed":
                    return "status-completed";
                default:
                    return "status-cancelled";
            }
        }
    }
}
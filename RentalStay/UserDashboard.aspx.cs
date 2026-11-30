using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace RentalStay
{
    public partial class UserDashboard : System.Web.UI.Page
    {
        // Retrieve SQL Server connection string from Web.config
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
                lblWelcomeName.Text = Session["FullName"] != null ? Session["FullName"].ToString() : "User";
                LoadDashboardStats();
                LoadRecentBookings();
                LoadLatestRooms();
            }
        }

        // Load booking summary counts and approved rooms count using exact schema columns
        private void LoadDashboardStats()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                string statsQuery = @"
                    SELECT 
                        (SELECT COUNT(*) FROM Bookings WHERE UserId = @UserId) AS TotalBookings,
                        (SELECT COUNT(*) FROM Bookings WHERE UserId = @UserId AND BookingStatus IN ('Approved', 'Ongoing', 'Completed')) AS ApprovedBookings,
                        (SELECT COUNT(*) FROM Bookings WHERE UserId = @UserId AND BookingStatus IN ('Pending', 'Upcoming')) AS PendingBookings,
                        (SELECT COUNT(*) FROM Rooms WHERE Status = 'Approved') AS AvailableRooms";

                using (SqlCommand cmd = new SqlCommand(statsQuery, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblTotalBookings.Text = reader["TotalBookings"].ToString();
                            lblApprovedBookings.Text = reader["ApprovedBookings"].ToString();
                            lblPendingBookings.Text = reader["PendingBookings"].ToString();
                            lblAvailableRooms.Text = reader["AvailableRooms"].ToString();
                        }
                    }
                }
            }
        }

        // Load top 5 most recent booking requests for the logged-in user
        private void LoadRecentBookings()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT TOP 5 
                        b.BookingId, 
                        ISNULL(b.MoveInDate, GETDATE()) AS CheckInDate, 
                        ISNULL(b.BookingStatus, 'Pending') AS Status,
                        ISNULL(r.Title, 'Room #' + CAST(b.RoomId AS NVARCHAR(20))) AS Title, 
                        ISNULL(r.City, 'Rajkot') AS City, 
                        ISNULL(r.PricePerNight, 0) AS RentAmount
                    FROM Bookings b
                    LEFT JOIN Rooms r ON b.RoomId = r.RoomId
                    WHERE b.UserId = @UserId
                    ORDER BY b.BookingId DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            rptRecentBookings.DataSource = dt;
                            rptRecentBookings.DataBind();
                            pnlNoBookings.Visible = false;
                        }
                        else
                        {
                            pnlNoBookings.Visible = true;
                        }
                    }
                }
            }
        }

        // Load top 3 latest approved rooms
        private void LoadLatestRooms()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT TOP 3 
                        RoomId, 
                        Title, 
                        ISNULL(City, 'Rajkot') AS City, 
                        ISNULL(PricePerNight, 0) AS RentAmount, 
                        ImageUrl
                    FROM Rooms
                    WHERE Status = 'Approved'
                    ORDER BY RoomId DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        rptLatestRooms.DataSource = dt;
                        rptLatestRooms.DataBind();
                    }
                }
            }
        }

        protected string GetStatusBadgeClass(string status)
        {
            switch (status.ToLower())
            {
                case "approved":
                case "ongoing":
                case "completed":
                    return "badge-approved";
                case "rejected":
                case "cancelled":
                    return "badge-rejected";
                default:
                    return "badge-pending";
            }
        }
    }
}
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace RentalStay.Owner
{
    public partial class OwnerDashboard : System.Web.UI.Page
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
                LoadDashboardStats();
                LoadRecentRequests();
                LoadOwnerRooms();
            }
        }

        // Load KPI counts strictly for the logged-in OwnerId
        private void LoadDashboardStats()
        {
            int ownerId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT 
                        (SELECT COUNT(*) FROM Rooms WHERE OwnerId = @OwnerId) AS TotalRooms,
                        (SELECT COUNT(*) FROM Bookings b INNER JOIN Rooms r ON b.RoomId = r.RoomId WHERE r.OwnerId = @OwnerId) AS TotalRequests,
                        (SELECT COUNT(*) FROM Bookings b INNER JOIN Rooms r ON b.RoomId = r.RoomId WHERE r.OwnerId = @OwnerId AND b.BookingStatus IN ('Pending', 'Upcoming')) AS PendingReq,
                        (SELECT COUNT(*) FROM Bookings b INNER JOIN Rooms r ON b.RoomId = r.RoomId WHERE r.OwnerId = @OwnerId AND b.BookingStatus IN ('Approved', 'Ongoing', 'Completed')) AS ApprovedReq,
                        (SELECT COUNT(*) FROM Bookings b INNER JOIN Rooms r ON b.RoomId = r.RoomId WHERE r.OwnerId = @OwnerId AND b.BookingStatus IN ('Rejected', 'Cancelled')) AS RejectedReq";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                    con.Open();

                    using (SqlDataReader r = cmd.ExecuteReader())
                    {
                        if (r.Read())
                        {
                            lblTotalRooms.Text = r["TotalRooms"].ToString();
                            lblTotalRequests.Text = r["TotalRequests"].ToString();
                            lblPendingRequests.Text = r["PendingReq"].ToString();
                            lblApprovedRequests.Text = r["ApprovedReq"].ToString();
                            lblRejectedRequests.Text = r["RejectedReq"].ToString();
                        }
                    }
                }
            }
        }

        // Load top 5 recent rental requests for the logged-in owner's rooms
        private void LoadRecentRequests()
        {
            int ownerId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT TOP 5 
                        b.BookingId, 
                        b.FullName, 
                        ISNULL(b.MoveInDate, GETDATE()) AS MoveInDate, 
                        ISNULL(b.BookingStatus, 'Pending') AS BookingStatus, 
                        ISNULL(b.CreatedAt, GETDATE()) AS CreatedAt, 
                        r.Title AS RoomTitle,
                        u.ProfileImage AS TenantImage
                    FROM Bookings b
                    INNER JOIN Rooms r ON b.RoomId = r.RoomId
                    LEFT JOIN Users u ON b.UserId = u.UserId
                    WHERE r.OwnerId = @OwnerId
                    ORDER BY b.BookingId DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            rptRecentRequests.DataSource = dt;
                            rptRecentRequests.DataBind();
                            rptRecentRequests.Visible = true;
                            pnlNoRequests.Visible = false;
                        }
                        else
                        {
                            rptRecentRequests.Visible = false;
                            pnlNoRequests.Visible = true;
                        }
                    }
                }
            }
        }

        // Load top 5 rooms belonging to the logged-in owner
        private void LoadOwnerRooms()
        {
            int ownerId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT TOP 5 
                        RoomId, 
                        Title, 
                        ISNULL(PricePerNight, 0) AS PricePerNight, 
                        ISNULL(Status, 'Pending') AS Status,
                        ImageUrl
                    FROM Rooms 
                    WHERE OwnerId = @OwnerId
                    ORDER BY RoomId DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            rptOwnerRooms.DataSource = dt;
                            rptOwnerRooms.DataBind();
                            rptOwnerRooms.Visible = true;
                            pnlNoRooms.Visible = false;
                        }
                        else
                        {
                            rptOwnerRooms.Visible = false;
                            pnlNoRooms.Visible = true;
                        }
                    }
                }
            }
        }

        public string GetStatusClass(string status)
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

        public string GetRoomStatusBadgeClass(string status)
        {
            switch (status.ToLower())
            {
                case "approved":
                case "available":
                    return "badge-available";
                case "occupied":
                    return "badge-occupied";
                default:
                    return "badge-pending";
            }
        }
    }
}
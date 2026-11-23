using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace RentalStay.Owner
{
    public partial class OwnerDashboard : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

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

        private void LoadDashboardStats()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT 
                                    (SELECT COUNT(*) FROM Rooms) AS TotalRooms,
                                    (SELECT COUNT(*) FROM Bookings) AS TotalRequests,
                                    (SELECT COUNT(*) FROM Bookings WHERE BookingStatus = 'Pending') AS PendingReq,
                                    (SELECT COUNT(*) FROM Bookings WHERE BookingStatus = 'Approved') AS ApprovedReq,
                                    (SELECT COUNT(*) FROM Bookings WHERE BookingStatus = 'Rejected') AS RejectedReq";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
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

        private void LoadRecentRequests()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT TOP 5 b.BookingId, b.FullName, b.MoveInDate, b.BookingStatus, ISNULL(b.CreatedAt, GETDATE()) AS CreatedAt, r.Title AS RoomTitle
                         FROM Bookings b
                         INNER JOIN Rooms r ON b.RoomId = r.RoomId
                         ORDER BY b.BookingId DESC";

                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Jo database ma records nathi to j demo rows add thase
                    if (dt.Rows.Count == 0)
                    {
                        dt.Rows.Add(1, "Priya Sharma", DateTime.Parse("2024-06-01"), "Pending", DateTime.Parse("2024-05-25"), "Deluxe Room #101");
                        dt.Rows.Add(2, "Amit Verma", DateTime.Parse("2024-05-28"), "Pending", DateTime.Parse("2024-05-22"), "Single Room #203");
                        dt.Rows.Add(3, "Neha Singh", DateTime.Parse("2024-06-01"), "Approved", DateTime.Parse("2024-05-20"), "Premium Room #302");
                        dt.Rows.Add(4, "Rahul Das", DateTime.Parse("2024-05-25"), "Rejected", DateTime.Parse("2024-05-18"), "Deluxe Room #102");
                        dt.Rows.Add(5, "Karan Patel", DateTime.Parse("2024-05-24"), "Approved", DateTime.Parse("2024-05-17"), "Single Room #201");
                    }

                    rptRecentRequests.DataSource = dt;
                    rptRecentRequests.DataBind();
                }
            }
        }

        private void LoadOwnerRooms()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT TOP 5 RoomId, Title, PricePerNight, ISNULL(Status, 'Available') AS Status,
                         ISNULL(ImageUrl, 'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=150&q=80') AS ImageUrl
                         FROM Rooms ORDER BY RoomId DESC";

                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Jo database ma rooms nathi to demo rows add thase
                    if (dt.Rows.Count == 0)
                    {
                        dt.Rows.Add(1, "Deluxe Room #101", 12000, "Occupied", "https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=150&q=80");
                        dt.Rows.Add(2, "Single Room #203", 8000, "Available", "https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=150&q=80");
                        dt.Rows.Add(3, "Premium Room #302", 15000, "Occupied", "https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=150&q=80");
                        dt.Rows.Add(4, "Deluxe Room #102", 12000, "Available", "https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=150&q=80");
                        dt.Rows.Add(5, "Single Room #201", 8000, "Available", "https://images.unsplash.com/photo-1555854877-bab0e564b8d5?auto=format&fit=crop&w=150&q=80");
                    }

                    rptOwnerRooms.DataSource = dt;
                    rptOwnerRooms.DataBind();
                }
            }
        }

        public string GetStatusClass(string status)
        {
            switch (status.ToLower())
            {
                case "approved":
                    return "badge-approved";
                case "rejected":
                    return "badge-rejected";
                default:
                    return "badge-pending";
            }
        }
    }
}
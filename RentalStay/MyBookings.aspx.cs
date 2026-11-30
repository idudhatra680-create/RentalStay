using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace RentalStay
{
    public partial class MyBookings : System.Web.UI.Page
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
                BindUserBookings();
            }
        }

        private void BindUserBookings()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            string statusFilter = ddlStatusFilter.SelectedValue;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT 
                        b.BookingId, 
                        ISNULL(b.MoveInDate, GETDATE()) AS CheckInDate, 
                        1 AS DurationMonths,
                        ISNULL(r.PricePerNight, 0) AS TotalAmount, 
                        ISNULL(b.BookingStatus, 'Pending') AS Status,
                        ISNULL(r.Title, 'Room #' + CAST(b.RoomId AS NVARCHAR(20))) AS Title, 
                        ISNULL(r.City, '') AS City, 
                        ISNULL(r.Address, '') AS Address, 
                        r.ImageUrl,
                        ISNULL(u.FullName, 'Owner') AS OwnerName
                    FROM Bookings b
                    LEFT JOIN Rooms r ON b.RoomId = r.RoomId
                    LEFT JOIN Users u ON r.OwnerId = u.UserId
                    WHERE b.UserId = @UserId";

                if (statusFilter != "All")
                {
                    query += " AND b.BookingStatus = @Status";
                }

                query += " ORDER BY b.BookingId DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    if (statusFilter != "All")
                    {
                        cmd.Parameters.AddWithValue("@Status", statusFilter);
                    }

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            rptBookings.DataSource = dt;
                            rptBookings.DataBind();
                            rptBookings.Visible = true;
                            pnlEmpty.Visible = false;
                        }
                        else
                        {
                            rptBookings.Visible = false;
                            pnlEmpty.Visible = true;
                        }
                    }
                }
            }
        }

        protected void ddlStatusFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            pnlAlert.Visible = false;
            BindUserBookings();
        }

        protected void rptBookings_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "CancelBooking")
            {
                int bookingId = Convert.ToInt32(e.CommandArgument);
                int userId = Convert.ToInt32(Session["UserId"]);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "UPDATE Bookings SET BookingStatus = 'Cancelled' WHERE BookingId = @BookingId AND UserId = @UserId AND BookingStatus IN ('Pending', 'Upcoming')";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@BookingId", bookingId);
                        cmd.Parameters.AddWithValue("@UserId", userId);

                        con.Open();
                        int rows = cmd.ExecuteNonQuery();

                        if (rows > 0)
                        {
                            pnlAlert.Visible = true;
                            lblAlert.Text = "Your pending booking request has been cancelled.";
                        }
                    }
                }

                BindUserBookings();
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
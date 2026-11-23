using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace RentalStay
{
    public partial class MyBookings : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Verify user session
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                ViewState["SelectedFilter"] = "All";
                BindUserBookings();
            }

            // Always reload count and active state so text never vanishes
            LoadBookingCounts();
            SetActiveTabClass(ViewState["SelectedFilter"] != null ? ViewState["SelectedFilter"].ToString() : "All");
        }

        private void LoadBookingCounts()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string countQuery = @"SELECT 
                                        COUNT(*) AS TotalCount,
                                        SUM(CASE WHEN BookingStatus = 'Pending' THEN 1 ELSE 0 END) AS PendingCount,
                                        SUM(CASE WHEN BookingStatus = 'Approved' THEN 1 ELSE 0 END) AS ApprovedCount,
                                        SUM(CASE WHEN BookingStatus = 'Rejected' THEN 1 ELSE 0 END) AS RejectedCount
                                      FROM Bookings WHERE UserId = @UserId";

                using (SqlCommand cmd = new SqlCommand(countQuery, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            int total = reader["TotalCount"] != DBNull.Value ? Convert.ToInt32(reader["TotalCount"]) : 0;
                            int pending = reader["PendingCount"] != DBNull.Value ? Convert.ToInt32(reader["PendingCount"]) : 0;
                            int approved = reader["ApprovedCount"] != DBNull.Value ? Convert.ToInt32(reader["ApprovedCount"]) : 0;
                            int rejected = reader["RejectedCount"] != DBNull.Value ? Convert.ToInt32(reader["RejectedCount"]) : 0;

                            btnTabAll.Text = "All (" + total + ")";
                            btnTabPending.Text = "Pending (" + pending + ")";
                            btnTabApproved.Text = "Approved (" + approved + ")";
                            btnTabRejected.Text = "Rejected (" + rejected + ")";
                        }
                    }
                }
            }
        }

        private void SetActiveTabClass(string currentFilter)
        {
            btnTabAll.CssClass = "tab-btn";
            btnTabPending.CssClass = "tab-btn";
            btnTabApproved.CssClass = "tab-btn";
            btnTabRejected.CssClass = "tab-btn";

            if (currentFilter == "Pending")
            {
                btnTabPending.CssClass = "tab-btn active";
            }
            else if (currentFilter == "Approved")
            {
                btnTabApproved.CssClass = "tab-btn active";
            }
            else if (currentFilter == "Rejected")
            {
                btnTabRejected.CssClass = "tab-btn active";
            }
            else
            {
                btnTabAll.CssClass = "tab-btn active";
            }
        }

        private void BindUserBookings()
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            string currentFilter = ViewState["SelectedFilter"] != null ? ViewState["SelectedFilter"].ToString() : "All";
            string searchKeyword = txtSearchBookings.Text.Trim();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT b.BookingId, b.RoomId, b.MoveInDate, b.BookingStatus, ISNULL(b.CreatedAt, GETDATE()) AS CreatedAt,
                                        r.Title, r.Address, r.City,
                                        ISNULL(r.ImageUrl, 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=600&q=80') AS ImageUrl
                                 FROM Bookings b
                                 INNER JOIN Rooms r ON b.RoomId = r.RoomId
                                 WHERE b.UserId = @UserId";

                SqlCommand cmd = new SqlCommand();
                cmd.Connection = con;
                cmd.Parameters.AddWithValue("@UserId", userId);

                if (currentFilter != "All")
                {
                    query += " AND b.BookingStatus = @Status";
                    cmd.Parameters.AddWithValue("@Status", currentFilter);
                }

                if (!string.IsNullOrEmpty(searchKeyword))
                {
                    query += " AND (r.Title LIKE @Search OR r.City LIKE @Search OR r.Address LIKE @Search)";
                    cmd.Parameters.AddWithValue("@Search", "%" + searchKeyword + "%");
                }

                query += " ORDER BY b.BookingId DESC";
                cmd.CommandText = query;

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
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
                        rptBookings.DataSource = null;
                        rptBookings.DataBind();
                        rptBookings.Visible = false;
                        pnlNoBookings.Visible = true;
                    }
                }
            }
        }

        protected void StatusTab_Click(object sender, EventArgs e)
        {
            LinkButton btn = (LinkButton)sender;
            string filter = btn.CommandArgument;
            ViewState["SelectedFilter"] = filter;

            SetActiveTabClass(filter);
            BindUserBookings();
        }

        protected void txtSearchBookings_TextChanged(object sender, EventArgs e)
        {
            BindUserBookings();
        }

        public string GetStatusClass(string status)
        {
            switch (status.ToLower())
            {
                case "approved":
                    return "badge-status status-approved";
                case "rejected":
                    return "badge-status status-rejected";
                default:
                    return "badge-status status-pending";
            }
        }

        public string GetStatusIcon(string status)
        {
            switch (status.ToLower())
            {
                case "approved":
                    return "<i class='fa-solid fa-check'></i>";
                case "rejected":
                    return "<i class='fa-solid fa-xmark'></i>";
                default:
                    return "<i class='fa-regular fa-clock'></i>";
            }
        }
    }
}
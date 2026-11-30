using System;
using System.Configuration;
using System.Data.SqlClient;

namespace RentalStay
{
    public partial class BookRoom : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (Request.QueryString["RoomId"] == null || !int.TryParse(Request.QueryString["RoomId"], out int roomId))
            {
                Response.Redirect("~/RoomListing.aspx");
                return;
            }

            if (!IsPostBack)
            {
                txtCheckInDate.Text = DateTime.Today.AddDays(1).ToString("yyyy-MM-dd");
                lnkBackDetails.NavigateUrl = "RoomDetails.aspx?RoomId=" + roomId;
                LoadUserDetails();
                LoadRoomSummary(roomId);
            }
        }

        private void LoadUserDetails()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT FullName, Email, Phone FROM Users WHERE UserId = @UserId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            txtTenantName.Text = reader["FullName"].ToString();
                            txtTenantPhone.Text = reader["Phone"] != DBNull.Value ? reader["Phone"].ToString() : "";
                            ViewState["TenantEmail"] = reader["Email"] != DBNull.Value ? reader["Email"].ToString() : "";
                        }
                    }
                }
            }
        }

        private void LoadRoomSummary(int roomId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT Title, City, Address, PricePerNight, SecurityDeposit, ImageUrl FROM Rooms WHERE RoomId = @RoomId AND Status = 'Approved'";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RoomId", roomId);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblRoomTitle.Text = reader["Title"].ToString();
                            lblRoomLocation.Text = reader["Address"].ToString() + ", " + reader["City"].ToString();

                            decimal rent = Convert.ToDecimal(reader["PricePerNight"]);
                            decimal deposit = reader["SecurityDeposit"] != DBNull.Value
                                ? Convert.ToDecimal(reader["SecurityDeposit"])
                                : 0;

                            ViewState["MonthlyRent"] = rent;
                            ViewState["SecurityDeposit"] = deposit;

                            lblMonthlyRent.Text = rent.ToString("N0");
                            lblSecurityDeposit.Text = deposit.ToString("N0");

                            string imgUrl = reader["ImageUrl"] != DBNull.Value ? reader["ImageUrl"].ToString() : "";
                            if (!string.IsNullOrEmpty(imgUrl))
                            {
                                imgRoomThumb.ImageUrl = ResolveUrl(imgUrl);
                            }

                            CalculateSummary();
                        }
                        else
                        {
                            Response.Redirect("~/RoomListing.aspx");
                        }
                    }
                }
            }
        }

        private void CalculateSummary()
        {
            decimal rent = ViewState["MonthlyRent"] != null ? Convert.ToDecimal(ViewState["MonthlyRent"]) : 0;
            decimal deposit = ViewState["SecurityDeposit"] != null ? Convert.ToDecimal(ViewState["SecurityDeposit"]) : 0;
            int months = Convert.ToInt32(ddlDuration.SelectedValue);

            lblMonthsCount.Text = months.ToString();
            lblTotalPayable.Text = (rent + deposit).ToString("N0");
        }

        protected void ddlDuration_SelectedIndexChanged(object sender, EventArgs e)
        {
            CalculateSummary();
        }

        // Insert booking request matching Bookings table columns
        protected void btnConfirmBooking_Click(object sender, EventArgs e)
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                int roomId = Convert.ToInt32(Request.QueryString["RoomId"]);
                DateTime moveInDate = Convert.ToDateTime(txtCheckInDate.Text);
                string fullName = txtTenantName.Text.Trim();
                string email = ViewState["TenantEmail"] != null ? ViewState["TenantEmail"].ToString() : "";
                string phone = txtTenantPhone.Text.Trim();

                if (moveInDate < DateTime.Today)
                {
                    pnlError.Visible = true;
                    lblError.Text = "Check-in date cannot be in the past.";
                    return;
                }

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    string checkQuery = "SELECT COUNT(*) FROM Bookings WHERE UserId = @UserId AND RoomId = @RoomId AND BookingStatus IN ('Pending', 'Upcoming', 'Approved', 'Ongoing')";
                    using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                    {
                        checkCmd.Parameters.AddWithValue("@UserId", userId);
                        checkCmd.Parameters.AddWithValue("@RoomId", roomId);

                        int existingCount = (int)checkCmd.ExecuteScalar();
                        if (existingCount > 0)
                        {
                            pnlError.Visible = true;
                            lblError.Text = "You already have an active or pending booking request for this room.";
                            return;
                        }
                    }

                    string insertQuery = @"
                        INSERT INTO Bookings (RoomId, UserId, FullName, Email, Phone, MoveInDate, BookingStatus, CreatedAt)
                        VALUES (@RoomId, @UserId, @FullName, @Email, @Phone, @MoveInDate, 'Pending', GETDATE())";

                    using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@RoomId", roomId);
                        cmd.Parameters.AddWithValue("@UserId", userId);
                        cmd.Parameters.AddWithValue("@FullName", fullName);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@Phone", phone);
                        cmd.Parameters.AddWithValue("@MoveInDate", moveInDate);

                        cmd.ExecuteNonQuery();
                    }
                }

                Response.Redirect("~/MyBookings.aspx");
            }
            catch (Exception ex)
            {
                pnlError.Visible = true;
                lblError.Text = "Unable to submit booking request: " + ex.Message;
            }
        }
    }
}
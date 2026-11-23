using System;
using System.Configuration;
using System.Data.SqlClient;

namespace RentalStay
{
    public partial class BookRoom : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Verify user session authentication
                if (Session["UserId"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                int roomId = 1;
                if (Request.QueryString["roomId"] != null && int.TryParse(Request.QueryString["roomId"], out int rId))
                {
                    roomId = rId;
                }

                lnkBackToRoom.NavigateUrl = "RoomDetails.aspx?id=" + roomId;
                txtMoveInDate.Text = DateTime.Now.AddDays(7).ToString("yyyy-MM-dd");

                // Auto-fill logged in user's profile information
                if (Session["FullName"] != null) txtFullName.Text = Session["FullName"].ToString();
                if (Session["Email"] != null) txtEmail.Text = Session["Email"].ToString();

                LoadRoomSummary(roomId);
            }
        }

        private void LoadRoomSummary(int roomId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT r.Title, r.City, r.Address, r.PricePerNight, 
                                        ISNULL(r.ImageUrl, 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=600&q=80') AS ImageUrl,
                                        u.FullName AS OwnerName, u.Email AS OwnerEmail, u.Phone AS OwnerPhone
                                 FROM Rooms r
                                 LEFT JOIN Users u ON r.OwnerId = u.UserId
                                 WHERE r.RoomId = @RoomId";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RoomId", roomId);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblRoomTitle.Text = reader["Title"].ToString();
                            lblPrice.Text = Convert.ToDecimal(reader["PricePerNight"]).ToString("N0");
                            lblRoomLocation.Text = $"{reader["Address"]}, {reader["City"]}";
                            imgRoomThumb.ImageUrl = ResolveUrl(reader["ImageUrl"].ToString());

                            if (reader["OwnerName"] != DBNull.Value) lblOwnerName.Text = reader["OwnerName"].ToString();
                            if (reader["OwnerEmail"] != DBNull.Value) lblOwnerEmail.Text = reader["OwnerEmail"].ToString();
                            if (reader["OwnerPhone"] != DBNull.Value) lblOwnerPhone.Text = reader["OwnerPhone"].ToString();
                        }
                        else
                        {
                            // Fallback default mock values
                            lblRoomTitle.Text = "Spacious Single Room";
                            lblPrice.Text = "12,000";
                            lblRoomLocation.Text = "Koramangala 4th Block, Bangalore";
                            imgRoomThumb.ImageUrl = "https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=600&q=80";
                        }
                    }
                }
            }
        }

        protected void btnSubmitBooking_Click(object sender, EventArgs e)
        {
            // Validate server-side before saving to database
            if (!Page.IsValid)
            {
                return;
            }

            int roomId = 1;
            if (Request.QueryString["roomId"] != null)
            {
                int.TryParse(Request.QueryString["roomId"], out roomId);
            }

            int userId = Session["UserId"] != null ? Convert.ToInt32(Session["UserId"]) : 1;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string insertQuery = @"INSERT INTO Bookings (RoomId, UserId, FullName, Email, Phone, Occupation, MoveInDate, Duration, Occupants, HasPets, Message, BookingStatus)
                                       VALUES (@RoomId, @UserId, @FullName, @Email, @Phone, @Occupation, @MoveInDate, @Duration, @Occupants, @HasPets, @Message, 'Pending')";

                using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                {
                    cmd.Parameters.AddWithValue("@RoomId", roomId);
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@FullName", txtFullName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Occupation", txtOccupation.Text.Trim());
                    cmd.Parameters.AddWithValue("@MoveInDate", Convert.ToDateTime(txtMoveInDate.Text));
                    cmd.Parameters.AddWithValue("@Duration", ddlDuration.SelectedValue);
                    cmd.Parameters.AddWithValue("@Occupants", Convert.ToInt32(txtOccupants.Text.Trim()));
                    cmd.Parameters.AddWithValue("@HasPets", ddlPets.SelectedValue);
                    cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());

                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            // Redirect user to MyBookings page upon successful submission
            Response.Redirect("MyBookings.aspx?status=success");
        }
    }
}
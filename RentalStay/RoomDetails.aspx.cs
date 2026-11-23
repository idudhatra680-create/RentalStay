using System;
using System.Configuration;
using System.Data.SqlClient;

namespace RentalStay
{
    public partial class RoomDetails : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Retrieve room ID from URL query string
                if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out int roomId))
                {
                    LoadRoomData(roomId);
                }
                else
                {
                    // Fallback to first room if ID not provided in URL
                    LoadRoomData(1);
                }
            }
        }

        private void LoadRoomData(int roomId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Query room record with owner details using LEFT JOIN
                string query = @"SELECT r.RoomId, r.Title, r.Description, r.City, r.Address, r.PricePerNight, 
                                        ISNULL(r.ImageUrl, 'https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=1000&q=80') AS ImageUrl,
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
                            lblAddress.Text = $"{reader["City"]}, {reader["Address"]}";
                            lblLocationSummary.Text = $"{reader["Address"]}, {reader["City"]}";
                            imgMainRoom.ImageUrl = ResolveUrl(reader["ImageUrl"].ToString());

                            if (reader["Description"] != DBNull.Value && !string.IsNullOrEmpty(reader["Description"].ToString()))
                            {
                                pDescription.InnerText = reader["Description"].ToString();
                            }

                            // Owner Information if mapped
                            if (reader["OwnerName"] != DBNull.Value && !string.IsNullOrEmpty(reader["OwnerName"].ToString()))
                            {
                                lblOwnerName.Text = reader["OwnerName"].ToString();
                            }
                            if (reader["OwnerEmail"] != DBNull.Value && !string.IsNullOrEmpty(reader["OwnerEmail"].ToString()))
                            {
                                lblOwnerEmail.Text = reader["OwnerEmail"].ToString();
                            }
                            if (reader["OwnerPhone"] != DBNull.Value && !string.IsNullOrEmpty(reader["OwnerPhone"].ToString()))
                            {
                                lblOwnerPhone.Text = reader["OwnerPhone"].ToString();
                            }
                        }
                        else
                        {
                            // Mock fallback values if matching record is not found in database
                            lblRoomTitle.Text = "Spacious Single Room in Koramangala";
                            lblPrice.Text = "12,000";
                            lblAddress.Text = "Koramangala 4th Block, Bangalore, Karnataka";
                            lblLocationSummary.Text = "Koramangala 4th Block, Bangalore, Karnataka";
                            imgMainRoom.ImageUrl = "https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=1000&q=80";
                        }
                    }
                }
            }
        }

        protected void btnSendRequest_Click(object sender, EventArgs e)
        {
            // Verify if user is logged in before initiating booking flow
            if (Session["UserId"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            else
            {
                string roomId = Request.QueryString["id"] ?? "1";
                Response.Redirect("BookRoom.aspx?roomId=" + roomId);
            }
        }
    }
}
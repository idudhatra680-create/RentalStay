using System;
using System.Configuration;
using System.Data.SqlClient;

namespace RentalStay
{
    public partial class RoomDetails : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["RoomId"] == null || !int.TryParse(Request.QueryString["RoomId"], out int roomId))
            {
                Response.Redirect("~/RoomListing.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadRoomDetails(roomId);
            }
        }

        private void LoadRoomDetails(int roomId)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT 
                        r.RoomId, r.Title, 
                        ISNULL(r.RoomType, 'Private Room') AS RoomType, 
                        ISNULL(r.City, '') AS City, 
                        ISNULL(r.Address, '') AS Address, 
                        ISNULL(r.Description, 'Well-maintained rental room with essential facilities.') AS Description, 
                        ISNULL(r.PricePerNight, 0) AS PricePerNight, 
                        ISNULL(r.SecurityDeposit, 0) AS SecurityDeposit, 
                        r.ImageUrl,
                        ISNULL(u.FullName, 'Property Owner') AS OwnerName, 
                        ISNULL(u.Phone, '') AS OwnerPhone
                    FROM Rooms r
                    LEFT JOIN Users u ON r.OwnerId = u.UserId
                    WHERE r.RoomId = @RoomId AND r.Status = 'Approved'";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RoomId", roomId);
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblTitle.Text = reader["Title"].ToString();
                            lblRoomType.Text = reader["RoomType"].ToString();
                            lblFullAddress.Text = reader["Address"].ToString() + ", " + reader["City"].ToString();
                            lblDescription.Text = reader["Description"].ToString();

                            decimal rent = Convert.ToDecimal(reader["PricePerNight"]);
                            lblRentAmount.Text = rent.ToString("N0");

                            decimal deposit = Convert.ToDecimal(reader["SecurityDeposit"]);
                            lblDeposit.Text = deposit.ToString("N0");

                            string imgUrl = reader["ImageUrl"] != DBNull.Value ? reader["ImageUrl"].ToString() : "";
                            if (!string.IsNullOrEmpty(imgUrl))
                            {
                                imgRoom.ImageUrl = ResolveUrl(imgUrl);
                            }

                            lblOwnerName.Text = reader["OwnerName"].ToString();
                            lblOwnerPhone.Text = !string.IsNullOrEmpty(reader["OwnerPhone"].ToString())
                                ? reader["OwnerPhone"].ToString()
                                : "Verified Host";

                            lnkBookNow.NavigateUrl = "BookRoom.aspx?RoomId=" + roomId;
                        }
                        else
                        {
                            Response.Redirect("~/RoomListing.aspx");
                        }
                    }
                }
            }
        }

        // Save room into SavedRooms table for logged-in user
        protected void btnSaveRoom_Click(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);
            int roomId = Convert.ToInt32(Request.QueryString["RoomId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                string checkQuery = "SELECT COUNT(*) FROM SavedRooms WHERE UserId = @UserId AND RoomId = @RoomId";
                using (SqlCommand checkCmd = new SqlCommand(checkQuery, con))
                {
                    checkCmd.Parameters.AddWithValue("@UserId", userId);
                    checkCmd.Parameters.AddWithValue("@RoomId", roomId);

                    int exists = (int)checkCmd.ExecuteScalar();
                    if (exists > 0)
                    {
                        pnlMessage.Visible = true;
                        lblMessage.Text = "This room is already in your saved list!";
                        return;
                    }
                }

                string insertQuery = "INSERT INTO SavedRooms (UserId, RoomId, SavedAt) VALUES (@UserId, @RoomId, GETDATE())";
                using (SqlCommand cmd = new SqlCommand(insertQuery, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);
                    cmd.Parameters.AddWithValue("@RoomId", roomId);
                    cmd.ExecuteNonQuery();
                }
            }

            pnlMessage.Visible = true;
            lblMessage.Text = "Room added to your saved list!";
        }
    }
}
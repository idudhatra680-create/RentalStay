using System;
using System.Configuration;
using System.Data.SqlClient;

namespace RentalStay.Owner
{
    public partial class OwnerRoomDetails : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;
        int roomId = 1;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (Request.QueryString["id"] != null && int.TryParse(Request.QueryString["id"], out int rId))
            {
                roomId = rId;
            }

            lnkHeaderEdit.NavigateUrl = $"~/Owner/EditRoom.aspx?id={roomId}";
            lnkQuickEdit.NavigateUrl = $"~/Owner/EditRoom.aspx?id={roomId}";

            if (!IsPostBack)
            {
                LoadRoomDetails(roomId);
            }
        }

        private void LoadRoomDetails(int id)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Rooms WHERE RoomId = @RoomId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RoomId", id);
                    con.Open();

                    using (SqlDataReader r = cmd.ExecuteReader())
                    {
                        if (r.Read())
                        {
                            lblRoomTitle.Text = r["Title"].ToString();
                            lblRoomType.Text = r["Title"].ToString();
                            string fullAddr = $"{r["Address"]}, {r["City"]}";
                            lblAddressHeader.Text = fullAddr;
                            lblLocationFull.Text = fullAddr;

                            decimal price = Convert.ToDecimal(r["PricePerNight"]);
                            lblPrice.Text = price.ToString("N0");
                            lblDeposit.Text = (price * 2).ToString("N0");

                            if (r["Description"] != DBNull.Value && !string.IsNullOrEmpty(r["Description"].ToString()))
                            {
                                lblDescription.Text = r["Description"].ToString();
                            }

                            string status = r["Status"] != DBNull.Value ? r["Status"].ToString() : "Available";
                            lblStatusBadge.Text = status;
                            lblStatusBadge.CssClass = status == "Occupied" ? "status-badge-hero status-occupied" : "status-badge-hero status-available";

                            if (r["ImageUrl"] != DBNull.Value && !string.IsNullOrEmpty(r["ImageUrl"].ToString()))
                            {
                                imgMain.ImageUrl = ResolveUrl(r["ImageUrl"].ToString());
                            }
                        }
                    }
                }
            }
        }

        protected void btnMarkOccupied_Click(object sender, EventArgs e)
        {
            UpdateRoomStatus("Occupied");
        }

        protected void btnMarkUnavailable_Click(object sender, EventArgs e)
        {
            UpdateRoomStatus("Unavailable");
        }

        private void UpdateRoomStatus(string newStatus)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "UPDATE Rooms SET Status = @Status WHERE RoomId = @RoomId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@RoomId", roomId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            LoadRoomDetails(roomId);
        }

        protected void btnDeleteRoom_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "DELETE FROM Bookings WHERE RoomId = @RoomId; DELETE FROM Rooms WHERE RoomId = @RoomId;";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RoomId", roomId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }
            Response.Redirect("~/Owner/MyRooms.aspx");
        }
    }
}
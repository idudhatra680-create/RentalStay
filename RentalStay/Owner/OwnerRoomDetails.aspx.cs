using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;

namespace RentalStay.Owner
{
    public partial class OwnerRoomDetails : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (Request.QueryString["id"] == null || !int.TryParse(Request.QueryString["id"], out int roomId))
            {
                Response.Redirect("~/Owner/MyRooms.aspx");
                return;
            }

            lnkHeaderEdit.NavigateUrl = $"~/Owner/EditRoom.aspx?id={roomId}";
            lnkQuickEdit.NavigateUrl = $"~/Owner/EditRoom.aspx?id={roomId}";

            if (!IsPostBack)
            {
                LoadRoomDetails(roomId);
                LoadRoomFacilities(roomId);
            }
        }

        private void LoadRoomDetails(int id)
        {
            int ownerId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Rooms WHERE RoomId = @RoomId AND OwnerId = @OwnerId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RoomId", id);
                    cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                    con.Open();

                    using (SqlDataReader r = cmd.ExecuteReader())
                    {
                        if (r.Read())
                        {
                            lblRoomTitle.Text = r["Title"].ToString();

                            string roomType = r["RoomType"] != DBNull.Value && !string.IsNullOrEmpty(r["RoomType"].ToString())
                                ? r["RoomType"].ToString()
                                : "Single Room";
                            lblRoomType.Text = roomType;
                            lblSpecType.Text = roomType;

                            string roomSize = r["RoomSize"] != DBNull.Value ? r["RoomSize"].ToString() : "120";
                            lblSpecSize.Text = roomSize + " sq.ft";

                            string floor = r["Floor"] != DBNull.Value && !string.IsNullOrEmpty(r["Floor"].ToString())
                                ? r["Floor"].ToString()
                                : "1st Floor";
                            lblSpecFloor.Text = floor;

                            string address = r["Address"] != DBNull.Value ? r["Address"].ToString() : "";
                            string city = r["City"] != DBNull.Value ? r["City"].ToString() : "";
                            string pincode = r["Pincode"] != DBNull.Value ? r["Pincode"].ToString() : "";

                            string fullAddr = $"{address}, {city}";
                            lblAddressHeader.Text = fullAddr;
                            lblLocationFull.Text = !string.IsNullOrEmpty(pincode) ? $"{fullAddr} {pincode}" : fullAddr;

                            // Update Google Map dynamically to room location
                            string encodedLoc = HttpUtility.UrlEncode(fullAddr);
                            iframeMap.Attributes["src"] = $"https://maps.google.com/maps?q={encodedLoc}&t=&z=13&ie=UTF8&iwloc=&output=embed";
                            lnkViewMap.NavigateUrl = $"https://maps.google.com/?q={encodedLoc}";

                            decimal price = r["PricePerNight"] != DBNull.Value ? Convert.ToDecimal(r["PricePerNight"]) : 0;
                            lblPrice.Text = price.ToString("N0");

                            decimal deposit = r["SecurityDeposit"] != DBNull.Value ? Convert.ToDecimal(r["SecurityDeposit"]) : 0;
                            lblDeposit.Text = deposit.ToString("N0");

                            lblDescription.Text = r["Description"] != DBNull.Value && !string.IsNullOrEmpty(r["Description"].ToString())
                                ? r["Description"].ToString()
                                : "Well-maintained rental room with essential facilities.";

                            string status = r["Status"] != DBNull.Value ? r["Status"].ToString() : "Pending";
                            lblStatusBadge.Text = status;
                            lblStatusBadge.CssClass = "status-badge-hero " + GetStatusBadgeClass(status);

                            if (r["ImageUrl"] != DBNull.Value && !string.IsNullOrEmpty(r["ImageUrl"].ToString()))
                            {
                                string resolvedImg = ResolveUrl(r["ImageUrl"].ToString());
                                imgMain.ImageUrl = resolvedImg;
                                imgThumb1.ImageUrl = resolvedImg;
                            }
                        }
                        else
                        {
                            Response.Redirect("~/Owner/MyRooms.aspx");
                        }
                    }
                }
            }
        }

        private void LoadRoomFacilities(int roomId)
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("FacilityName");

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "SELECT FacilityName FROM RoomFacilities WHERE RoomId = @RoomId";
                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@RoomId", roomId);
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            da.Fill(dt);
                        }
                    }
                }
            }
            catch
            {
                // Fallback if table does not exist
            }

            if (dt.Rows.Count == 0)
            {
                dt.Rows.Add("Wi-Fi");
                dt.Rows.Add("Water Supply");
                dt.Rows.Add("Attached Bathroom");
                dt.Rows.Add("Furnished");
            }

            rptFacilities.DataSource = dt;
            rptFacilities.DataBind();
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
            int ownerId = Convert.ToInt32(Session["UserId"]);
            int roomId = Convert.ToInt32(Request.QueryString["id"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "UPDATE Rooms SET Status = @Status WHERE RoomId = @RoomId AND OwnerId = @OwnerId";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Status", newStatus);
                    cmd.Parameters.AddWithValue("@RoomId", roomId);
                    cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            LoadRoomDetails(roomId);
        }

        protected void btnDeleteRoom_Click(object sender, EventArgs e)
        {
            int ownerId = Convert.ToInt32(Session["UserId"]);
            int roomId = Convert.ToInt32(Request.QueryString["id"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    IF EXISTS (SELECT 1 FROM Rooms WHERE RoomId = @RoomId AND OwnerId = @OwnerId)
                    BEGIN
                        DELETE FROM Bookings WHERE RoomId = @RoomId;
                        DELETE FROM RoomImages WHERE RoomId = @RoomId;
                        DELETE FROM RoomFacilities WHERE RoomId = @RoomId;
                        DELETE FROM Rooms WHERE RoomId = @RoomId AND OwnerId = @OwnerId;
                    END";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@RoomId", roomId);
                    cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
            }

            Response.Redirect("~/Owner/MyRooms.aspx");
        }

        private string GetStatusBadgeClass(string status)
        {
            switch (status.ToLower())
            {
                case "approved":
                case "available":
                    return "status-available";
                case "occupied":
                    return "status-occupied";
                case "rejected":
                case "unavailable":
                    return "status-rejected";
                default:
                    return "status-pending";
            }
        }
    }
}
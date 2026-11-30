using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace RentalStay.Owner
{
    public partial class MyRooms : System.Web.UI.Page
    {
        // Connection string configured in Web.config
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Verify active session authentication
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindOwnerRooms();
            }
        }

        /// <summary>
        /// Retrieves and binds all rooms belonging to the logged-in owner.
        /// </summary>
        private void BindOwnerRooms()
        {
            int ownerId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT 
                                    RoomId, 
                                    Title, 
                                    ISNULL(Address, '') AS Address, 
                                    ISNULL(City, '') AS City, 
                                    ISNULL(RoomType, 'Single Room') AS RoomType,
                                    ISNULL(RoomSize, 120) AS RoomSize,
                                    ISNULL(Floor, '1st Floor') AS Floor,
                                    ISNULL(PricePerNight, 0) AS PricePerNight, 
                                    ISNULL(Status, 'Pending') AS Status,
                                    ImageUrl,
                                    ISNULL(CreatedAt, GETDATE()) AS CreatedAt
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
                            pnlNoRooms.Visible = false;
                            rptMyRooms.Visible = true;
                            rptMyRooms.DataSource = dt;
                            rptMyRooms.DataBind();
                        }
                        else
                        {
                            rptMyRooms.Visible = false;
                            pnlNoRooms.Visible = true;
                        }
                    }
                }
            }
        }

        /// <summary>
        /// Handles Repeater commands such as record deletion for the logged-in owner's room.
        /// </summary>
        protected void rptMyRooms_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteRoom")
            {
                int roomId = Convert.ToInt32(e.CommandArgument);
                int ownerId = Convert.ToInt32(Session["UserId"]);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    // Cascading delete restricted to the logged-in OwnerId
                    string deleteQuery = @"
                        IF EXISTS (SELECT 1 FROM Rooms WHERE RoomId = @RoomId AND OwnerId = @OwnerId)
                        BEGIN
                            DELETE FROM Bookings WHERE RoomId = @RoomId;
                            DELETE FROM RoomImages WHERE RoomId = @RoomId;
                            DELETE FROM RoomFacilities WHERE RoomId = @RoomId;
                            DELETE FROM Rooms WHERE RoomId = @RoomId AND OwnerId = @OwnerId;
                        END";

                    using (SqlCommand cmd = new SqlCommand(deleteQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@RoomId", roomId);
                        cmd.Parameters.AddWithValue("@OwnerId", ownerId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                // Re-bind the updated listing
                BindOwnerRooms();
            }
        }

        /// <summary>
        /// Returns CSS badge class based on room approval/availability status.
        /// </summary>
        public string GetStatusBadgeClass(string status)
        {
            switch (status.ToLower())
            {
                case "approved":
                case "available":
                    return "status-available";
                case "occupied":
                    return "status-occupied";
                case "rejected":
                    return "status-rejected";
                default:
                    return "status-pending";
            }
        }
    }
}
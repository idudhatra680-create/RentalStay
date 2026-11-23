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
        /// Retrieves and binds all rooms belonging to the system/owner.
        /// </summary>
        private void BindOwnerRooms()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT RoomId, Title, Address, City, PricePerNight, 
                                        ISNULL(Status, 'Available') AS Status,
                                        ISNULL(ImageUrl, 'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=600&q=80') AS ImageUrl,
                                        ISNULL(CreatedAt, GETDATE()) AS CreatedAt
                                 FROM Rooms
                                 ORDER BY RoomId DESC";

                using (SqlDataAdapter da = new SqlDataAdapter(query, con))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    // Mock data fallback if database contains no records
                    if (dt.Rows.Count == 0)
                    {
                        dt.Rows.Add(1, "Deluxe Room #101", "Koramangala 4th Block", "Bangalore", 12000, "Available", "https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=600&q=80", DateTime.Parse("2024-05-12"));
                        dt.Rows.Add(2, "Single Room #203", "Indiranagar", "Bangalore", 8000, "Available", "https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=600&q=80", DateTime.Parse("2024-05-10"));
                        dt.Rows.Add(3, "Premium Room #302", "HSR Layout", "Bangalore", 15000, "Occupied", "https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=600&q=80", DateTime.Parse("2024-05-05"));
                        dt.Rows.Add(4, "Deluxe Room #102", "Koramangala 4th Block", "Bangalore", 12000, "Available", "https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=600&q=80", DateTime.Parse("2024-05-01"));
                    }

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

        /// <summary>
        /// Handles Repeater commands such as record deletion.
        /// </summary>
        protected void rptMyRooms_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteRoom")
            {
                int roomId = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    // Cascading delete to maintain foreign key integrity
                    string deleteQuery = @"DELETE FROM Bookings WHERE RoomId = @RoomId;
                                           DELETE FROM Rooms WHERE RoomId = @RoomId;";

                    using (SqlCommand cmd = new SqlCommand(deleteQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@RoomId", roomId);
                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                // Re-bind the updated listing
                BindOwnerRooms();
            }
        }
    }
}
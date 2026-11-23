using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace RentalStay
{
    public partial class UserDashboard : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindRecommendedRooms();
            }
        }

        private void BindRecommendedRooms()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT TOP 3 RoomId, Title, City, Address, PricePerNight, ISNULL(ImageUrl, 'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af') AS ImageUrl FROM Rooms WHERE Status = 'Available'";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        // જો ટેબલમાં હજુ કોઈ રેકોર્ડ ન હોય, તો ડેમો ડેટા રો તરીકે ઉમેરવા
                        if (dt.Rows.Count == 0)
                        {
                            dt.Rows.Add(1, "Deluxe Room in Koramangala", "Bangalore", "Koramangala", 12000, "https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=600&q=80");
                            dt.Rows.Add(2, "Premium Room in HSR Layout", "Bangalore", "HSR Layout", 11000, "https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=600&q=80");
                            dt.Rows.Add(3, "Studio Room in Indiranagar", "Bangalore", "Indiranagar", 15000, "https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=600&q=80");
                        }

                        rptRooms.DataSource = dt;
                        rptRooms.DataBind();
                    }
                }
            }
        }
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string city = txtCitySearch.Text.Trim();
            Response.Redirect("RoomListing.aspx?city=" + Server.UrlEncode(city));
        }
    }
}
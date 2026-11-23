using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace RentalStay
{
    public partial class RoomListing : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Capture search query from Dashboard if passed via URL
                if (Request.QueryString["city"] != null)
                {
                    txtSearchLocation.Text = Request.QueryString["city"].ToString();
                }

                BindRooms();
            }
        }

        private void BindRooms()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT RoomId, Title, City, Address, PricePerNight, ISNULL(ImageUrl, 'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af') AS ImageUrl FROM Rooms WHERE Status = 'Available'";

                // Search by Location text
                if (!string.IsNullOrEmpty(txtSearchLocation.Text.Trim()))
                {
                    query += " AND (City LIKE @Search OR Address LIKE @Search OR Title LIKE @Search)";
                }

                // Checkbox location filters
                string locationFilters = "";
                if (chkKoramangala.Checked) locationFilters += "'Koramangala',";
                if (chkHSR.Checked) locationFilters += "'HSR Layout',";
                if (chkIndiranagar.Checked) locationFilters += "'Indiranagar',";
                if (chkBTM.Checked) locationFilters += "'BTM Layout',";
                if (chkWhitefield.Checked) locationFilters += "'Whitefield',";

                if (!string.IsNullOrEmpty(locationFilters))
                {
                    locationFilters = locationFilters.TrimEnd(',');
                    query += " AND City IN (" + locationFilters + ")";
                }

                // Sorting condition
                if (ddlSortBy.SelectedValue == "PriceLow")
                {
                    query += " ORDER BY PricePerNight ASC";
                }
                else if (ddlSortBy.SelectedValue == "PriceHigh")
                {
                    query += " ORDER BY PricePerNight DESC";
                }
                else
                {
                    query += " ORDER BY RoomId DESC";
                }

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    if (!string.IsNullOrEmpty(txtSearchLocation.Text.Trim()))
                    {
                        cmd.Parameters.AddWithValue("@Search", "%" + txtSearchLocation.Text.Trim() + "%");
                    }

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        // Fallback sample mock data if database is empty
                        if (dt.Rows.Count == 0 && string.IsNullOrEmpty(txtSearchLocation.Text.Trim()))
                        {
                            dt.Rows.Add(1, "Deluxe Room in Koramangala", "Koramangala", "Bangalore", 12000, "https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=600&q=80");
                            dt.Rows.Add(2, "Premium Room in HSR Layout", "HSR Layout", "Bangalore", 11000, "https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=600&q=80");
                            dt.Rows.Add(3, "Studio Room in Indiranagar", "Indiranagar", "Bangalore", 15000, "https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=600&q=80");
                            dt.Rows.Add(4, "PG for Girls in BTM Layout", "BTM Layout", "Bangalore", 9500, "https://images.unsplash.com/photo-1555854877-bab0e564b8d5?auto=format&fit=crop&w=600&q=80");
                        }

                        lblResultCount.Text = dt.Rows.Count.ToString();
                        rptRoomList.DataSource = dt;
                        rptRoomList.DataBind();
                    }
                }
            }
        }

        protected void btnSearchRooms_Click(object sender, EventArgs e)
        {
            BindRooms();
        }

        protected void FilterChanged(object sender, EventArgs e)
        {
            BindRooms();
        }

        protected void ddlSortBy_SelectedIndexChanged(object sender, EventArgs e)
        {
            BindRooms();
        }

        protected void btnClearAll_Click(object sender, EventArgs e)
        {
            txtSearchLocation.Text = "";
            chkKoramangala.Checked = false;
            chkHSR.Checked = false;
            chkIndiranagar.Checked = false;
            chkBTM.Checked = false;
            chkWhitefield.Checked = false;
            ddlSortBy.SelectedIndex = 0;
            BindRooms();
        }
    }
}
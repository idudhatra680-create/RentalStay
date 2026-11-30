using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace RentalStay
{
    public partial class RoomListing : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCitiesDropdown();
                BindRooms();
            }
        }

        // Populate distinct cities from approved rooms
        private void LoadCitiesDropdown()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT DISTINCT City FROM Rooms WHERE Status = 'Approved' AND City IS NOT NULL AND City <> '' ORDER BY City ASC";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    con.Open();
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            string city = reader["City"].ToString();
                            ddlCity.Items.Add(new ListItem(city, city));
                        }
                    }
                }
            }
        }

        // Fetch and bind approved rooms based on active filters
        private void BindRooms()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT 
                        RoomId, 
                        Title, 
                        ISNULL(RoomType, 'Private Room') AS RoomType, 
                        ISNULL(City, '') AS City, 
                        ISNULL(Address, '') AS Address, 
                        ISNULL(Description, '') AS Description, 
                        ISNULL(PricePerNight, 0) AS RentAmount, 
                        ImageUrl
                    FROM Rooms
                    WHERE Status = 'Approved'";

                List<SqlParameter> parameters = new List<SqlParameter>();

                if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                {
                    query += " AND (Title LIKE @Keyword OR Address LIKE @Keyword OR Description LIKE @Keyword)";
                    parameters.Add(new SqlParameter("@Keyword", "%" + txtSearch.Text.Trim() + "%"));
                }

                if (!string.IsNullOrEmpty(ddlCity.SelectedValue))
                {
                    query += " AND City = @City";
                    parameters.Add(new SqlParameter("@City", ddlCity.SelectedValue));
                }

                if (!string.IsNullOrEmpty(ddlRoomType.SelectedValue))
                {
                    query += " AND RoomType = @RoomType";
                    parameters.Add(new SqlParameter("@RoomType", ddlRoomType.SelectedValue));
                }

                decimal maxBudget = Convert.ToDecimal(ddlMaxBudget.SelectedValue);
                if (maxBudget > 0)
                {
                    query += " AND PricePerNight <= @MaxBudget";
                    parameters.Add(new SqlParameter("@MaxBudget", maxBudget));
                }

                query += " ORDER BY RoomId DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddRange(parameters.ToArray());

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        lblRoomCount.Text = dt.Rows.Count.ToString();

                        if (dt.Rows.Count > 0)
                        {
                            rptRooms.DataSource = dt;
                            rptRooms.DataBind();
                            rptRooms.Visible = true;
                            pnlNoRooms.Visible = false;
                        }
                        else
                        {
                            rptRooms.Visible = false;
                            pnlNoRooms.Visible = true;
                        }
                    }
                }
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            BindRooms();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            ddlCity.SelectedIndex = 0;
            ddlRoomType.SelectedIndex = 0;
            ddlMaxBudget.SelectedIndex = 0;
            BindRooms();
        }
    }
}
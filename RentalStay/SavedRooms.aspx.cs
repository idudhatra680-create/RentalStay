using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace RentalStay
{
    public partial class SavedRooms : System.Web.UI.Page
    {
        private readonly string connStr = ConfigurationManager.ConnectionStrings["RentalStayConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindSavedRooms();
            }
        }

        // Fetch all saved rooms for the logged-in user from SQL Server
        private void BindSavedRooms()
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT 
                        s.SavedId,
                        r.RoomId, 
                        r.Title, 
                        ISNULL(r.RoomType, 'Private Room') AS RoomType, 
                        ISNULL(r.City, '') AS City, 
                        ISNULL(r.Address, '') AS Address, 
                        ISNULL(r.PricePerNight, 0) AS PricePerNight, 
                        r.ImageUrl
                    FROM SavedRooms s
                    INNER JOIN Rooms r ON s.RoomId = r.RoomId
                    WHERE s.UserId = @UserId
                    ORDER BY s.SavedId DESC";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@UserId", userId);

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            rptSavedRooms.DataSource = dt;
                            rptSavedRooms.DataBind();
                            rptSavedRooms.Visible = true;
                            pnlEmpty.Visible = false;
                        }
                        else
                        {
                            rptSavedRooms.Visible = false;
                            pnlEmpty.Visible = true;
                        }
                    }
                }
            }
        }

        // Remove a room from SavedRooms table
        protected void rptSavedRooms_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "RemoveSaved")
            {
                int savedId = Convert.ToInt32(e.CommandArgument);
                int userId = Convert.ToInt32(Session["UserId"]);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string deleteQuery = "DELETE FROM SavedRooms WHERE SavedId = @SavedId AND UserId = @UserId";
                    using (SqlCommand cmd = new SqlCommand(deleteQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@SavedId", savedId);
                        cmd.Parameters.AddWithValue("@UserId", userId);

                        con.Open();
                        int rows = cmd.ExecuteNonQuery();

                        if (rows > 0)
                        {
                            pnlAlert.Visible = true;
                            lblAlert.Text = "Room removed from your saved list.";
                        }
                    }
                }

                BindSavedRooms();
            }
        }
    }
}
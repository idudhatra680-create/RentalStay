using System;

namespace RentalStay
{
    public partial class User : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is logged in
                if (Session["UserId"] != null)
                {
                    pnlLoggedIn.Visible = true;
                    pnlGuest.Visible = false;

                    string fullName = Session["FullName"] != null ? Session["FullName"].ToString().Trim() : "User";
                    lblUserName.Text = fullName;

                    // Check if profile image exists in session
                    if (Session["ProfileImage"] != null && !string.IsNullOrEmpty(Session["ProfileImage"].ToString()))
                    {
                        // Show profile image
                        imgUserProfile.ImageUrl = ResolveUrl(Session["ProfileImage"].ToString());
                        imgUserProfile.Visible = true;
                        pnlAvatarLetter.Visible = false;
                    }
                    else
                    {
                        // Show first letter avatar initial
                        imgUserProfile.Visible = false;
                        pnlAvatarLetter.Visible = true;

                        if (!string.IsNullOrEmpty(fullName))
                        {
                            lblAvatarInitial.Text = fullName.Substring(0, 1).ToUpper();
                        }
                        else
                        {
                            lblAvatarInitial.Text = "U";
                        }
                    }
                }
                else
                {
                    // User is not logged in
                    pnlLoggedIn.Visible = false;
                    pnlGuest.Visible = true;
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
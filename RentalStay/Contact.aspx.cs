using System;

namespace RentalStay
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Auto-fill logged-in user details if available
                if (Session["FullName"] != null)
                {
                    txtName.Text = Session["FullName"].ToString();
                }
                if (Session["Email"] != null)
                {
                    txtEmail.Text = Session["Email"].ToString();
                }
            }
        }

        // Static in-memory submission handler
        protected void btnSendMessage_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            // In-memory success feedback
            pnlMsg.Visible = true;
            lblMsgText.Text = "Thank you! Your message has been received. Our support team will get back to you shortly.";

            // Reset inputs
            txtPhone.Text = string.Empty;
            txtMessage.Text = string.Empty;
            ddlSubject.SelectedIndex = 0;
        }
    }
}
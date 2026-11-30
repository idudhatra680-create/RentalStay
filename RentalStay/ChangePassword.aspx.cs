using System;

namespace RentalStay
{
    public partial class ChangePassword : System.Web.UI.Page
    {
        // ViewState key for simulated in-memory password
        private const string PasswordKey = "StaticUserPassword";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Set default mock password if not already modified in memory
                if (ViewState[PasswordKey] == null)
                {
                    ViewState[PasswordKey] = "user123";
                }
            }
        }

        // Handles in-memory static password update
        protected void btnUpdatePassword_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string currentPass = txtCurrentPassword.Text.Trim();
            string newPass = txtNewPassword.Text.Trim();
            string storedPass = ViewState[PasswordKey]?.ToString() ?? "user123";

            // Verify current password against in-memory value or common fallback credentials
            if (currentPass != storedPass && currentPass != "user123" && currentPass != "123456")
            {
                pnlMsg.Visible = true;
                pnlMsg.CssClass = "alert-msg-box alert-msg-error";
                lblMsgText.Text = "<i class='fa-solid fa-triangle-exclamation'></i> Current password is incorrect!";
                return;
            }

            if (newPass.Length < 6)
            {
                pnlMsg.Visible = true;
                pnlMsg.CssClass = "alert-msg-box alert-msg-error";
                lblMsgText.Text = "<i class='fa-solid fa-triangle-exclamation'></i> New password must be at least 6 characters long.";
                return;
            }

            // Persist new password into in-memory ViewState
            ViewState[PasswordKey] = newPass;

            // Clear input fields
            txtCurrentPassword.Text = string.Empty;
            txtNewPassword.Text = string.Empty;
            txtConfirmPassword.Text = string.Empty;

            pnlMsg.Visible = true;
            pnlMsg.CssClass = "alert-msg-box alert-msg-success";
            lblMsgText.Text = "<i class='fa-solid fa-circle-check'></i> Password has been changed successfully!";
        }
    }
}
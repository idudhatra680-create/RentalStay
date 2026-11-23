<%@ Page Title="Reset Password" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeBehind="ResetPassword.aspx.cs" Inherits="RentalStay.ResetPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .reset-card {
            display: flex;
            background: #ffffff;
            border-radius: 24px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.04);
            border: 1px solid #edf2f7;
            width: 100%;
            max-width: 860px;
            min-height: 440px;
            overflow: hidden;
        }

        /* Left Side Form */
        .reset-form-side {
            flex: 1.15;
            padding: 48px 42px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .reset-form-side h2 {
            font-size: 24px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 6px;
        }

        .reset-form-side .subtitle {
            font-size: 13px;
            color: #6b7280;
            margin-bottom: 24px;
        }

        .form-group {
            margin-bottom: 16px;
        }

        .form-label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 6px;
        }

        .input-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-wrapper i.prefix-icon {
            position: absolute;
            left: 14px;
            color: #9ca3af;
            font-size: 14px;
        }

        .input-wrapper i.suffix-icon {
            position: absolute;
            right: 14px;
            color: #9ca3af;
            font-size: 14px;
            cursor: pointer;
        }

        .form-input {
            width: 100%;
            padding: 11px 38px 11px 38px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-size: 13px;
            outline: none;
            color: #111827;
        }

        .form-input:focus {
            border-color: #236c39;
            box-shadow: 0 0 0 2px rgba(35, 108, 57, 0.12);
        }

        .btn-reset-action {
            width: 100%;
            background-color: #236c39;
            color: #ffffff;
            border: none;
            padding: 12px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
            margin-top: 6px;
        }

        .btn-reset-action:hover {
            background-color: #1b532c;
        }

        .back-link-box {
            text-align: center;
            margin-top: 22px;
        }

        .back-link-box a {
            font-size: 13px;
            color: #4b5563;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .back-link-box a:hover {
            color: #236c39;
        }

        .error-msg {
            color: #dc2626;
            font-size: 11px;
            margin-top: 4px;
            display: block;
        }

        /* Right Side Illustration */
        .reset-banner-side {
            flex: 1;
            background: radial-gradient(circle, #eaf6ee 0%, #f4fbf6 70%, #ffffff 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px;
            border-left: 1px solid #f1f5f9;
        }

        .lock-badge {
            width: 160px;
            height: 160px;
            background: linear-gradient(135deg, #2d7a46 0%, #1e5a32 100%);
            border-radius: 36px;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            box-shadow: 0 20px 40px rgba(35, 108, 57, 0.25);
        }

        .lock-badge i.main-lock {
            font-size: 72px;
            color: #ffffff;
        }

        .check-badge {
            position: absolute;
            bottom: -8px;
            right: -8px;
            width: 44px;
            height: 44px;
            background-color: #10b981;
            border: 4px solid #ffffff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #ffffff;
            font-size: 18px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="reset-card">
        <!-- Left Side: Form -->
        <div class="reset-form-side">
            <h2>Reset Your Password</h2>
            <p class="subtitle">Set a new password for your account.</p>

            <asp:Label ID="lblMsg" runat="server" Visible="false" Style="font-size: 12px; display: block; margin-bottom: 12px;"></asp:Label>

            <!-- New Password -->
            <div class="form-group">
                <label class="form-label">New Password</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-lock prefix-icon"></i>
                    <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-input" placeholder="Enter new password"></asp:TextBox>
                    <i class="fa-regular fa-eye-slash suffix-icon" id="toggleNewPass" onclick="toggleVisibility('<%= txtNewPassword.ClientID %>', 'toggleNewPass')"></i>
                </div>
                <asp:RequiredFieldValidator ID="rfvNewPass" runat="server" ControlToValidate="txtNewPassword"
                    ErrorMessage="New password is required" CssClass="error-msg" Display="Dynamic" />
            </div>

            <!-- Confirm New Password -->
            <div class="form-group">
                <label class="form-label">Confirm New Password</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-lock prefix-icon"></i>
                    <asp:TextBox ID="txtConfirmNewPassword" runat="server" TextMode="Password" CssClass="form-input" placeholder="Confirm new password"></asp:TextBox>
                    <i class="fa-regular fa-eye-slash suffix-icon" id="toggleConfirmPass" onclick="toggleVisibility('<%= txtConfirmNewPassword.ClientID %>', 'toggleConfirmPass')"></i>
                </div>
                <asp:RequiredFieldValidator ID="rfvConfirmPass" runat="server" ControlToValidate="txtConfirmNewPassword"
                    ErrorMessage="Confirm password is required" CssClass="error-msg" Display="Dynamic" />
                <asp:CompareValidator ID="cvPassMatch" runat="server" ControlToValidate="txtConfirmNewPassword"
                    ControlToCompare="txtNewPassword" ErrorMessage="Passwords do not match" CssClass="error-msg" Display="Dynamic" />
            </div>

            <asp:Button ID="btnResetPassword" runat="server" Text="Reset Password" CssClass="btn-reset-action" OnClick="btnResetPassword_Click" />

            <div class="back-link-box">
                <a href="Login.aspx"><i class="fa-solid fa-arrow-left"></i> Back to Login</a>
            </div>
        </div>

        <!-- Right Side: Lock Illustration -->
        <div class="reset-banner-side">
            <div class="lock-badge">
                <i class="fa-solid fa-lock main-lock"></i>
                <div class="check-badge">
                    <i class="fa-solid fa-check"></i>
                </div>
            </div>
        </div>
    </div>

    <!-- Toggle Password Visibility Script -->
    <script>
        function toggleVisibility(inputId, iconId) {
            var input = document.getElementById(inputId);
            var icon = document.getElementById(iconId);
            if (input.type === "password") {
                input.type = "text";
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            } else {
                input.type = "password";
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            }
        }
    </script>
</asp:Content>
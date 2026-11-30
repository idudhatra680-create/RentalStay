<%@ Page Title="Change Password" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="RentalStay.ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-container {
            max-width: 980px;
            margin: 36px auto 70px auto;
            padding: 0 20px;
            box-sizing: border-box;
        }

        .profile-header {
            margin-bottom: 24px;
        }

        .profile-header h1 {
            font-size: 26px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .profile-header p {
            font-size: 13px;
            color: #64748b;
        }

        /* Top Settings Tabs */
        .settings-tabs {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 24px;
        }

        .tab-pill {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 9px 18px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            color: #64748b;
            text-decoration: none;
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            cursor: pointer;
            transition: all 0.2s;
        }

        .tab-pill.active {
            background-color: #f1f5f9;
            color: #0f172a;
            border-color: #cbd5e1;
        }

        /* Main Form Card */
        .password-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 16px;
            padding: 32px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.02);
            max-width: 540px;
            box-sizing: border-box;
        }

        .card-top-row {
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 1px solid #f1f5f9;
        }

        .card-top-row h2 {
            font-size: 18px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .card-top-row p {
            font-size: 12px;
            color: #64748b;
        }

        .field-box {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 18px;
        }

        .field-box label {
            font-size: 12px;
            font-weight: 600;
            color: #334155;
        }

        .input-icon-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-icon-wrapper i.prefix-icon {
            position: absolute;
            left: 14px;
            color: #94a3b8;
            font-size: 13px;
        }

        .form-input {
            width: 100%;
            padding: 11px 14px 11px 38px;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 8px;
            font-size: 13px;
            color: #1e293b;
            outline: none;
            background: #ffffff;
            box-sizing: border-box;
            transition: border-color 0.2s;
        }

        .form-input:focus {
            border-color: var(--primary, #196f3d);
        }

        .error-msg {
            color: #ef4444;
            font-size: 11px;
            margin-top: 3px;
            display: block;
        }

        .btn-update-pass {
            background-color: var(--primary, #196f3d);
            color: #ffffff;
            border: none;
            padding: 12px 28px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
            margin-top: 8px;
        }

        .btn-update-pass:hover {
            background-color: #145a32;
        }

        .alert-msg-box {
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .alert-msg-success {
            background-color: #f0fdf4;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        .alert-msg-error {
            background-color: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="profile-container">
        
        <!-- Header -->
        <div class="profile-header">
            <h1>Account Settings</h1>
            <p>Manage your personal information and account security.</p>
        </div>

        <!-- Navigation Tabs -->
        <div class="settings-tabs">
            <a href="Profile.aspx" class="tab-pill">
                <i class="fa-regular fa-user"></i> Personal Information
            </a>
            <span class="tab-pill active">
                <i class="fa-solid fa-lock"></i> Change Password
            </span>
        </div>

        <!-- Notification Message -->
        <asp:Panel ID="pnlMsg" runat="server" Visible="false">
            <asp:Label ID="lblMsgText" runat="server"></asp:Label>
        </asp:Panel>

        <!-- Form Card -->
        <div class="password-card">
            <div class="card-top-row">
                <h2>Change Password</h2>
                <p>Ensure your account is using a long, secure password.</p>
            </div>

            <!-- Current Password -->
            <div class="field-box">
                <label>Current Password</label>
                <div class="input-icon-wrapper">
                    <i class="fa-solid fa-lock prefix-icon"></i>
                    <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" CssClass="form-input" placeholder="Enter current password"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvCurrent" runat="server" ControlToValidate="txtCurrentPassword"
                    ErrorMessage="Current password is required" CssClass="error-msg" Display="Dynamic" />
            </div>

            <!-- New Password -->
            <div class="field-box">
                <label>New Password</label>
                <div class="input-icon-wrapper">
                    <i class="fa-solid fa-key prefix-icon"></i>
                    <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-input" placeholder="Enter new password (min. 6 characters)"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvNew" runat="server" ControlToValidate="txtNewPassword"
                    ErrorMessage="New password is required" CssClass="error-msg" Display="Dynamic" />
            </div>

            <!-- Confirm New Password -->
            <div class="field-box">
                <label>Confirm New Password</label>
                <div class="input-icon-wrapper">
                    <i class="fa-solid fa-check-double prefix-icon"></i>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-input" placeholder="Re-type new password"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirmPassword"
                    ErrorMessage="Please confirm your new password" CssClass="error-msg" Display="Dynamic" />
                <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword"
                    ControlToCompare="txtNewPassword" ErrorMessage="Passwords do not match" CssClass="error-msg" Display="Dynamic" />
            </div>

            <asp:Button ID="btnUpdatePassword" runat="server" Text="Update Password" CssClass="btn-update-pass" OnClick="btnUpdatePassword_Click" />
        </div>

    </div>
</asp:Content>
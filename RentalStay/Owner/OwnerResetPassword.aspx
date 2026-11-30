<%@ Page Title="Change Password" Language="C#" MasterPageFile="~/Owner/Owner.Master" AutoEventWireup="true" CodeBehind="OwnerResetPassword.aspx.cs" Inherits="RentalStay.Owner.OwnerResetPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .cp-container {
            max-width: 600px;
            margin: 30px auto 60px auto;
            box-sizing: border-box;
        }

        .cp-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 20px;
            padding: 36px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.02);
        }

        .cp-header {
            margin-bottom: 24px;
            border-bottom: 1px solid #f1f5f9;
            padding-bottom: 16px;
        }

        .cp-header h1 {
            font-size: 22px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 6px 0;
        }

        .cp-header p {
            font-size: 13px;
            color: #64748b;
            margin: 0;
        }

        .form-group {
            margin-bottom: 18px;
        }

        .form-label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #334155;
            margin-bottom: 6px;
        }

        .form-control {
            width: 100%;
            height: 44px;
            padding: 0 14px;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 10px;
            font-size: 14px;
            color: #1e293b;
            background: #f8fafc;
            outline: none;
            transition: border-color 0.2s, background 0.2s;
            box-sizing: border-box;
        }

        .form-control:focus {
            background: #ffffff;
            border-color: var(--primary, #196f3d);
        }

        .error-text {
            display: block;
            font-size: 12px;
            color: #ef4444;
            margin-top: 5px;
            font-weight: 500;
        }

        .alert-box {
            padding: 12px 16px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .alert-success {
            background: #eafaf1;
            color: #196f3d;
            border: 1px solid #a7f3d0;
        }

        .alert-danger {
            background: #fef2f2;
            color: #ef4444;
            border: 1px solid #fecaca;
        }

        .btn-actions {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 14px;
            margin-top: 26px;
        }

        .btn-back {
            text-decoration: none;
            color: #64748b;
            font-size: 13px;
            font-weight: 600;
            padding: 10px 18px;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            transition: background 0.2s;
        }

        .btn-back:hover {
            background: #f1f5f9;
            color: #0f172a;
        }

        .btn-update {
            background: var(--primary, #196f3d);
            color: #ffffff;
            border: none;
            padding: 12px 26px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-update:hover {
            background: #145a32;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="cp-container">
        <div class="cp-card">
            <div class="cp-header">
                <h1><i class="fa-solid fa-lock" style="color: #196f3d; margin-right: 8px;"></i>Change Owner Password</h1>
                <p>Keep your property owner account secure by updating your password regularly.</p>
            </div>

            <!-- Status Alert Panel -->
            <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert-box">
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </asp:Panel>

            <!-- Current Password -->
            <div class="form-group">
                <label class="form-label">Current Password</label>
                <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter your current password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvCurrent" runat="server" ControlToValidate="txtCurrentPassword"
                    ErrorMessage="Current password is required." CssClass="error-text" Display="Dynamic" />
            </div>

            <!-- New Password -->
            <div class="form-group">
                <label class="form-label">New Password</label>
                <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Enter new password (min 6 characters)"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvNew" runat="server" ControlToValidate="txtNewPassword"
                    ErrorMessage="New password is required." CssClass="error-text" Display="Dynamic" />
            </div>

            <!-- Confirm New Password -->
            <div class="form-group">
                <label class="form-label">Confirm New Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Re-enter new password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirmPassword"
                    ErrorMessage="Please confirm your new password." CssClass="error-text" Display="Dynamic" />
                <asp:CompareValidator ID="cvPasswordMatch" runat="server" ControlToValidate="txtConfirmPassword"
                    ControlToCompare="txtNewPassword" Operator="Equal" Type="String"
                    ErrorMessage="New password and confirm password do not match." CssClass="error-text" Display="Dynamic" />
            </div>

            <!-- Action Buttons -->
            <div class="btn-actions">
                <a href='<%= ResolveUrl("~/Owner/OwnerProfile.aspx") %>' class="btn-back">&larr; Back to Profile</a>
                <asp:Button ID="btnUpdatePassword" runat="server" Text="Update Password" CssClass="btn-update" OnClick="btnUpdatePassword_Click" />
            </div>
        </div>
    </div>
</asp:Content>
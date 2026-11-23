<%@ Page Title="Forgot Password" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="RentalStay.ForgotPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .forgot-card {
            display: flex;
            background: #ffffff;
            border-radius: 24px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.04);
            border: 1px solid #edf2f7;
            width: 100%;
            max-width: 820px;
            min-height: 420px;
            overflow: hidden;
        }

        /* Left Side Illustration */
        .forgot-banner-side {
            flex: 1.1;
            background: #fbfcfe;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px;
            border-right: 1px solid #f1f5f9;
        }

        .forgot-banner-side img {
            max-width: 100%;
            height: auto;
            border-radius: 16px;
            object-fit: contain;
        }

        /* Right Side Form */
        .forgot-form-side {
            flex: 1.2;
            padding: 48px 42px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .forgot-form-side h2 {
            font-size: 24px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 8px;
        }

        .forgot-form-side .subtitle {
            font-size: 13px;
            color: #6b7280;
            line-height: 1.5;
            margin-bottom: 24px;
        }

        .form-group {
            margin-bottom: 20px;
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

        .form-input {
            width: 100%;
            padding: 11px 14px 11px 38px;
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

        .btn-submit-action {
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
        }

        .btn-submit-action:hover {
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
            transition: color 0.2s;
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
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="forgot-card">
        <!-- Left Side: Vector/Image -->
        <div class="forgot-banner-side">
            <img src="https://img.freepik.com/free-vector/forgot-password-concept-illustration_114360-1123.jpg" alt="Forgot Password Illustration" />
        </div>

        <!-- Right Side: Form -->
        <div class="forgot-form-side">
            <h2>Forgot Password?</h2>
            <p class="subtitle">No worries! Enter your email address and we'll send you a link to reset your password.</p>

            <asp:Label ID="lblMsg" runat="server" Visible="false" Style="font-size: 12px; display: block; margin-bottom: 12px;"></asp:Label>

            <!-- Email Address -->
            <div class="form-group">
                <label class="form-label">Email Address</label>
                <div class="input-wrapper">
                    <i class="fa-regular fa-envelope prefix-icon"></i>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" placeholder="Enter your email address"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                    ErrorMessage="Email is required" CssClass="error-msg" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                    ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$"
                    ErrorMessage="Invalid email format" CssClass="error-msg" Display="Dynamic" />
            </div>

            <asp:Button ID="btnSendLink" runat="server" Text="Send Reset Link" CssClass="btn-submit-action" OnClick="btnSendLink_Click" />

            <div class="back-link-box">
                <a href="Login.aspx"><i class="fa-solid fa-arrow-left"></i> Back to Login</a>
            </div>
        </div>
    </div>
</asp:Content>
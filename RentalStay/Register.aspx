<%@ Page Title="Register" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="RentalStay.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .register-container {
            display: flex;
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.04);
            border: 1px solid #f1f5f9;
            width: 100%;
            max-width: 900px;
            min-height: 560px;
            overflow: hidden;
        }

        .form-side {
            flex: 1.3;
            padding: 40px;
        }

        .form-side h2 {
            font-size: 24px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 4px;
        }

        .form-side .subtitle {
            font-size: 13px;
            color: #6b7280;
            margin-bottom: 20px;
        }

        /* Role Selector Pills */
        .role-selector {
            display: flex;
            gap: 10px;
            margin-bottom: 22px;
        }

        .role-btn {
            flex: 1;
            padding: 9px;
            border-radius: 8px;
            border: 1.5px solid #e5e7eb;
            background: #ffffff;
            color: #4b5563;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: all 0.2s;
        }

        .role-btn.active {
            background: #236c39;
            border-color: #236c39;
            color: #ffffff;
        }

        /* Input Controls */
        .form-group {
            margin-bottom: 14px;
        }

        .form-label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 5px;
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
            padding: 10px 14px 10px 38px;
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

        .btn-register {
            width: 100%;
            background-color: #236c39;
            color: #ffffff;
            border: none;
            padding: 12px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 10px;
        }

        .btn-register:hover {
            background-color: #1b532c;
        }

        .login-prompt {
            text-align: center;
            font-size: 13px;
            color: #4b5563;
            margin-top: 15px;
        }

        .login-prompt a {
            color: #236c39;
            text-decoration: none;
            font-weight: 600;
        }

        .error-msg {
            color: #dc2626;
            font-size: 11px;
            margin-top: 3px;
            display: block;
        }

        /* Info/Illustration Side */
        .info-side {
            flex: 1;
            background-color: #fcfdfd;
            border-left: 1px solid #f3f4f6;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 40px;
            text-align: center;
        }

        .icon-circle {
            width: 110px;
            height: 110px;
            background-color: #eaf6ee;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 24px;
        }

        .icon-circle i {
            font-size: 48px;
            color: #236c39;
        }

        .info-side h3 {
            font-size: 18px;
            font-weight: 700;
            margin-bottom: 20px;
            color: #111827;
        }

        .perks-list {
            list-style: none;
            text-align: left;
        }

        .perks-list li {
            font-size: 13px;
            color: #4b5563;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .perks-list li i {
            color: #236c39;
            font-size: 14px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="register-container">
        <!-- Form Left Side -->
        <div class="form-side">
            <h2>Create Your Account</h2>
            <p class="subtitle">Register and get started</p>

            <!-- Role Selection Hidden Field & Buttons -->
            <asp:HiddenField ID="hfRole" runat="server" Value="User" />
            <div class="role-selector">
                <button type="button" class="role-btn active" id="btnUser" onclick="setRole('User')">
                    <i class="fa-solid fa-user"></i> User
                </button>
                <button type="button" class="role-btn" id="btnOwner" onclick="setRole('Owner')">
                    <i class="fa-solid fa-house"></i> Owner
                </button>
                <button type="button" class="role-btn" id="btnAdmin" onclick="setRole('Admin')">
                    <i class="fa-solid fa-shield-halved"></i> Admin
                </button>
            </div>

            <asp:Label ID="lblMsg" runat="server" Visible="false" Style="font-size: 12px; display: block; margin-bottom: 10px;"></asp:Label>

            <!-- Full Name -->
            <div class="form-group">
                <label class="form-label">Full Name</label>
                <div class="input-wrapper">
                    <i class="fa-regular fa-user prefix-icon"></i>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-input" placeholder="Enter your full name"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtFullName"
                    ErrorMessage="Full Name is required" CssClass="error-msg" Display="Dynamic" />
            </div>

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

            <!-- Phone Number -->
            <div class="form-group">
                <label class="form-label">Phone Number</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-phone prefix-icon"></i>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-input" placeholder="Enter your phone number"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone"
                    ErrorMessage="Phone number is required" CssClass="error-msg" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone"
                    ValidationExpression="^[0-9]{10}$"
                    ErrorMessage="Enter a valid 10-digit phone number" CssClass="error-msg" Display="Dynamic" />
            </div>

            <!-- Password -->
            <div class="form-group">
                <label class="form-label">Password</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-lock prefix-icon"></i>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-input" placeholder="Create a password"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                    ErrorMessage="Password is required" CssClass="error-msg" Display="Dynamic" />
            </div>

            <!-- Confirm Password -->
            <div class="form-group">
                <label class="form-label">Confirm Password</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-lock prefix-icon"></i>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-input" placeholder="Confirm your password"></asp:TextBox>
                </div>
                <asp:RequiredFieldValidator ID="rfvConfirmPass" runat="server" ControlToValidate="txtConfirmPassword"
                    ErrorMessage="Confirm password is required" CssClass="error-msg" Display="Dynamic" />
                <asp:CompareValidator ID="cvPass" runat="server" ControlToValidate="txtConfirmPassword"
                    ControlToCompare="txtPassword" ErrorMessage="Passwords do not match" CssClass="error-msg" Display="Dynamic" />
            </div>

            <!-- Submit Button -->
            <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn-register" OnClick="btnRegister_Click" />

            <div class="login-prompt">
                Already have an account? <a href="Login.aspx">Login</a>
            </div>
        </div>

        <!-- Info/Illustration Right Side -->
        <div class="info-side">
            <div class="icon-circle">
                <i class="fa-solid fa-clipboard-check"></i>
            </div>
            <h3>Why Register?</h3>
            <ul class="perks-list">
                <li><i class="fa-solid fa-circle-check"></i> Save your favorite rooms</li>
                <li><i class="fa-solid fa-circle-check"></i> Manage bookings easily</li>
                <li><i class="fa-solid fa-circle-check"></i> Get personalized recommendations</li>
            </ul>
        </div>
    </div>

    <!-- Script for Role Selector -->
    <script>
        function setRole(roleName) {
            document.getElementById('<%= hfRole.ClientID %>').value = roleName;
            document.getElementById('btnUser').classList.remove('active');
            document.getElementById('btnOwner').classList.remove('active');
            document.getElementById('btnAdmin').classList.remove('active');

            if (roleName === 'User') document.getElementById('btnUser').classList.add('active');
            if (roleName === 'Owner') document.getElementById('btnOwner').classList.add('active');
            if (roleName === 'Admin') document.getElementById('btnAdmin').classList.add('active');
        }
    </script>
</asp:Content>
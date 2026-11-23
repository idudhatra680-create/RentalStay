<%@ Page Title="Login" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="RentalStay.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .login-card {
            display: flex;
            background: #ffffff;
            border-radius: 24px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.04);
            border: 1px solid #edf2f7;
            width: 100%;
            max-width: 900px;
            min-height: 520px;
            overflow: hidden;
        }

        /* Left Side */
        .login-form-side {
            flex: 1.15;
            padding: 42px 40px;
        }

        .login-form-side h2 {
            font-size: 24px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 4px;
        }

        .login-form-side .subtitle {
            font-size: 13px;
            color: #6b7280;
            margin-bottom: 22px;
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

        /* Inputs */
        .form-group {
            margin-bottom: 14px;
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
            padding: 10px 38px 10px 38px;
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

        .forgot-link-box {
            text-align: right;
            margin-top: 4px;
            margin-bottom: 16px;
        }

        .forgot-link-box a {
            font-size: 12px;
            color: #236c39;
            text-decoration: none;
            font-weight: 600;
        }

        .btn-login {
            width: 100%;
            background-color: #236c39;
            color: #ffffff;
            border: none;
            padding: 11px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-login:hover {
            background-color: #1b532c;
        }

        .divider-box {
            display: flex;
            align-items: center;
            text-align: center;
            margin: 16px 0;
            color: #9ca3af;
            font-size: 12px;
        }

        .divider-box::before, .divider-box::after {
            content: '';
            flex: 1;
            border-bottom: 1px solid #e5e7eb;
        }

        .divider-box:not(:empty)::before {
            margin-right: 10px;
        }

        .divider-box:not(:empty)::after {
            margin-left: 10px;
        }

        .btn-google {
            width: 100%;
            background: #ffffff;
            border: 1px solid #d1d5db;
            color: #374151;
            padding: 10px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-google:hover {
            background-color: #f9fafb;
        }

        .register-prompt {
            text-align: center;
            font-size: 13px;
            color: #4b5563;
            margin-top: 18px;
        }

        .register-prompt a {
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

        /* Right Side Banner */
        .login-banner-side {
            flex: 1;
            background: linear-gradient(180deg, #f8fbf9 0%, #edf7f0 100%);
            border-left: 1px solid #f1f5f9;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            padding: 35px;
            text-align: center;
        }

        .login-banner-side h3 {
            font-size: 20px;
            font-weight: 700;
            color: #111827;
            margin-bottom: 8px;
            line-height: 1.3;
        }

        .login-banner-side p {
            font-size: 12px;
            color: #6b7280;
            line-height: 1.5;
            margin-bottom: 22px;
            max-width: 280px;
        }

        .banner-img-box {
            width: 100%;
            max-width: 320px;
            height: 190px;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 10px 20px rgba(0,0,0,0.08);
        }

        .banner-img-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="login-card">
        <!-- Left Side: Login Form -->
        <div class="login-form-side">
            <h2>Welcome Back!</h2>
            <p class="subtitle">Login to access your account</p>

            <!-- Role Selector -->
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

            <!-- Password -->
            <div class="form-group">
                <label class="form-label">Password</label>
                <div class="input-wrapper">
                    <i class="fa-solid fa-lock prefix-icon"></i>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-input" placeholder="Enter your password"></asp:TextBox>
                    <i class="fa-regular fa-eye-slash suffix-icon" id="togglePassword" onclick="togglePassVisibility()"></i>
                </div>
                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword"
                    ErrorMessage="Password is required" CssClass="error-msg" Display="Dynamic" />
            </div>

            <div class="forgot-link-box">
                <a href="ForgotPassword.aspx">Forgot Password?</a>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnLogin_Click" />

            <div class="divider-box">or</div>

            <button type="button" class="btn-google">
                <img src="https://www.gstatic.com/firebasejs/ui/2.0.0/images/auth/google.svg" width="16" height="16" alt="Google" />
                Continue with Google
            </button>

            <div class="register-prompt">
                Don't have an account? <a href="Register.aspx">Register</a>
            </div>
        </div>

        <!-- Right Side: Banner -->
        <div class="login-banner-side">
            <h3>Find the perfect place to<br />call home.</h3>
            <p>Trusted by thousands of users to find their ideal rooms and PGs.</p>
            <div class="banner-img-box">
                <img src="https://images.unsplash.com/photo-1586023492125-27b2c045efd7?auto=format&fit=crop&w=700&q=80" alt="Rental Home Interior" />
            </div>
        </div>
    </div>

    <!-- Scripts for Role Switching & Password Visibility -->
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

        function togglePassVisibility() {
            var passInput = document.getElementById('<%= txtPassword.ClientID %>');
            var icon = document.getElementById('togglePassword');
            if (passInput.type === "password") {
                passInput.type = "text";
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            } else {
                passInput.type = "password";
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            }
        }
    </script>
</asp:Content>
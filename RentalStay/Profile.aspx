<%@ Page Title="Profile Settings" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="RentalStay.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-container {
            max-width: 980px;
            margin: 36px auto 70px auto;
            padding: 0 20px;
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
            border: 1px solid var(--border);
            cursor: pointer;
            transition: all 0.2s;
        }

        .tab-pill.active {
            background-color: #f1f5f9;
            color: #0f172a;
            border-color: #cbd5e1;
        }

        /* Main Form Card */
        .profile-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 32px;
            box-shadow: 0 2px 12px rgba(0, 0, 0, 0.02);
        }

        .card-top-row {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 28px;
            padding-bottom: 20px;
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

        .btn-change-photo {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            color: #334155;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-change-photo:hover {
            border-color: var(--primary);
            color: var(--primary);
            background: #f8fafc;
        }

        /* Two Column Grid */
        .form-grid-2col {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 22px;
            margin-bottom: 20px;
        }

        .form-group-full {
            margin-bottom: 20px;
        }

        .field-box {
            display: flex;
            flex-direction: column;
            gap: 6px;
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

        .input-icon-wrapper i {
            position: absolute;
            left: 14px;
            color: #94a3b8;
            font-size: 13px;
        }

        .form-input {
            width: 100%;
            padding: 11px 14px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            color: #1e293b;
            outline: none;
            background: #ffffff;
            transition: border-color 0.2s;
        }

        .form-input.has-icon {
            padding-left: 38px;
        }

        .form-input:focus {
            border-color: var(--primary);
        }

        textarea.form-input {
            resize: vertical;
            min-height: 80px;
        }

        .char-counter {
            text-align: right;
            font-size: 11px;
            color: #94a3b8;
            margin-top: 4px;
        }

        .btn-save-profile {
            background-color: var(--primary);
            color: #ffffff;
            border: none;
            padding: 12px 28px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
            margin-top: 10px;
        }

        .btn-save-profile:hover {
            background-color: var(--primary-dark);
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
            <h1>Profile Settings</h1>
            <p>Manage your personal information and account security.</p>
        </div>

        <!-- Navigation Tabs -->
        <div class="settings-tabs">
            <span class="tab-pill active">
                <i class="fa-regular fa-user"></i> Personal Information
            </span>
            <a href="ChangePassword.aspx" class="tab-pill">
                <i class="fa-solid fa-lock"></i> Change Password
            </a>
        </div>

        <!-- Notification Message -->
        <asp:Panel ID="pnlMsg" runat="server" Visible="false">
            <asp:Label ID="lblMsgText" runat="server"></asp:Label>
        </asp:Panel>

        <!-- Main Form Card -->
        <div class="profile-card">
            
            <div class="card-top-row">
                <div>
                    <h2>Personal Information</h2>
                    <p>Update your personal details and how others see you on RentRoom.</p>
                </div>
                <div>
                    <!-- Hidden FileUpload triggered by button -->
                    <asp:FileUpload ID="fuProfilePhoto" runat="server" Style="display: none;" onchange="this.form.submit();" />
                    <button type="button" class="btn-change-photo" onclick="document.getElementById('<%= fuProfilePhoto.ClientID %>').click();">
                        <i class="fa-solid fa-camera"></i> Change Photo
                    </button>
                </div>
            </div>

            <!-- Row 1: Full Name & Email -->
            <div class="form-grid-2col">
                <div class="field-box">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-input"></asp:TextBox>
                </div>
                <div class="field-box">
                    <label>Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input" TextMode="Email"></asp:TextBox>
                </div>
            </div>

            <!-- Row 2: Phone & Date of Birth -->
            <div class="form-grid-2col">
                <div class="field-box">
                    <label>Phone Number</label>
                    <div class="input-icon-wrapper">
                        <i class="fa-solid fa-phone"></i>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-input has-icon"></asp:TextBox>
                    </div>
                </div>
                <div class="field-box">
                    <label>Date of Birth</label>
                    <div class="input-icon-wrapper">
                        <i class="fa-regular fa-calendar"></i>
                        <asp:TextBox ID="txtDob" runat="server" TextMode="Date" CssClass="form-input has-icon"></asp:TextBox>
                    </div>
                </div>
            </div>

            <!-- Row 3: Gender & Occupation -->
            <div class="form-grid-2col">
                <div class="field-box">
                    <label>Gender</label>
                    <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-input">
                        <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                        <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                        <asp:ListItem Text="Other" Value="Other"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="field-box">
                    <label>Occupation</label>
                    <div class="input-icon-wrapper">
                        <i class="fa-solid fa-briefcase"></i>
                        <asp:TextBox ID="txtOccupation" runat="server" CssClass="form-input has-icon"></asp:TextBox>
                    </div>
                </div>
            </div>

            <!-- Row 4: Address -->
            <div class="form-group-full">
                <div class="field-box">
                    <label>Address</label>
                    <div class="input-icon-wrapper">
                        <i class="fa-solid fa-location-dot"></i>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-input has-icon"></asp:TextBox>
                    </div>
                </div>
            </div>

            <!-- Row 5: About Me -->
            <div class="form-group-full">
                <div class="field-box">
                    <label>About Me</label>
                    <div class="input-icon-wrapper">
                        <i class="fa-regular fa-user" style="top: 14px;"></i>
                        <asp:TextBox ID="txtAboutMe" runat="server" TextMode="MultiLine" CssClass="form-input has-icon" MaxLength="200" onkeyup="updateCharCount(this);"></asp:TextBox>
                    </div>
                    <div class="char-counter"><span id="charCount">49</span>/200</div>
                </div>
            </div>

            <asp:Button ID="btnSaveChanges" runat="server" Text="Save Changes" CssClass="btn-save-profile" OnClick="btnSaveChanges_Click" />

        </div>

    </div>

    <script>
        function updateCharCount(val) {
            var len = val.value.length;
            document.getElementById("charCount").innerText = len;
        }

        // Initialize character count on load
        window.addEventListener("DOMContentLoaded", function () {
            var aboutMe = document.getElementById('<%= txtAboutMe.ClientID %>');
            if (aboutMe) {
                document.getElementById("charCount").innerText = aboutMe.value.length;
            }
        });
    </script>
</asp:Content>
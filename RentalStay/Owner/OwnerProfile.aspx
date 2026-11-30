<%@ Page Title="Owner Profile" Language="C#" MasterPageFile="~/Owner/Owner.Master" AutoEventWireup="true" CodeBehind="OwnerProfile.aspx.cs" Inherits="RentalStay.Owner.OwnerProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-container {
            width: 100%;
            max-width: 100%;
            margin: 0;
            padding: 0;
        }

        .page-header-row {
            margin-bottom: 24px;
        }

        .page-header-row h1 {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .page-header-row p {
            font-size: 13px;
            color: #64748b;
        }

        /* Top Navigation Tabs */
        .profile-tabs-nav {
            display: flex;
            align-items: center;
            gap: 28px;
            border-bottom: 1px solid var(--border);
            margin-bottom: 28px;
        }

        .tab-nav-item {
            padding: 10px 4px 14px 4px;
            font-size: 14px;
            font-weight: 600;
            color: #64748b;
            text-decoration: none;
            position: relative;
            cursor: pointer;
            border: none;
            background: none;
        }

        .tab-nav-item:hover {
            color: #0f172a;
        }

        .tab-nav-item.active {
            color: var(--primary);
            font-weight: 700;
        }

        .tab-nav-item.active::after {
            content: '';
            position: absolute;
            bottom: -1px;
            left: 0;
            width: 100%;
            height: 2px;
            background-color: var(--primary);
            border-radius: 2px;
        }

        /* Main Profile Card */
        .profile-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 32px 36px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            margin-bottom: 40px;
        }

        .profile-card h2 {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 24px;
        }

        /* Avatar Row */
        .avatar-action-row {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 30px;
        }

        .profile-avatar-preview {
            width: 80px;
            height: 80px;
            min-width: 80px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #e2e8f0;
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
        }

        /* Form Grid */
        .form-grid-2col {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px 24px;
            margin-bottom: 20px;
        }

        .form-group-single {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 20px;
        }

        .field-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        label {
            font-size: 12px;
            font-weight: 600;
            color: #64748b;
        }

        .input-control {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            color: #0f172a;
            outline: none;
            background: #ffffff;
            transition: border-color 0.2s;
        }

        .input-control:focus {
            border-color: var(--primary);
        }

        .input-control:disabled, .input-control[readonly] {
            background-color: #f8fafc;
            color: #64748b;
            cursor: not-allowed;
        }

        textarea.input-control {
            resize: vertical;
            min-height: 80px;
        }

        /* Action Row */
        .card-actions-row {
            display: flex;
            justify-content: flex-end;
            margin-top: 28px;
        }

        .btn-save-changes {
            padding: 11px 32px;
            background-color: var(--primary);
            color: #ffffff;
            font-size: 13px;
            font-weight: 700;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-save-changes:hover {
            background-color: var(--primary-dark);
        }

        .validator-error {
            color: #ef4444;
            font-size: 11px;
            font-weight: 500;
            margin-top: 3px;
            display: block;
        }

        /* Notification */
        .alert-box {
            padding: 12px 18px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .alert-success {
            background: #f0fdf4;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        .alert-danger {
            background: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="profile-container">
        
        <!-- Header -->
        <div class="page-header-row">
            <h1>Owner Profile</h1>
            <p>Manage your personal information and account settings.</p>
        </div>

        <!-- Tabs Navigation -->
        <div class="profile-tabs-nav">
            <asp:Button ID="btnTabProfile" runat="server" Text="Profile Information" CssClass="tab-nav-item active" OnClick="btnTabProfile_Click" CausesValidation="false" />
            <asp:Button ID="btnTabPassword" runat="server" Text="Change Password" CssClass="tab-nav-item" OnClick="btnTabPassword_Click" CausesValidation="false" />
        </div>

        <asp:Panel ID="pnlAlert" runat="server" Visible="false">
            <asp:Label ID="lblAlertMsg" runat="server"></asp:Label>
        </asp:Panel>

        <!-- Profile Information Panel -->
        <asp:Panel ID="pnlProfileInfo" runat="server" Visible="true" CssClass="profile-card">
            <h2>Profile Information</h2>

            <!-- Avatar Row -->
            <div class="avatar-action-row">
                <asp:Image ID="imgAvatarPreview" runat="server" CssClass="profile-avatar-preview" 
                    ImageUrl="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&w=150&q=80" />
                
                <asp:FileUpload ID="fuProfilePhoto" runat="server" Style="display: none;" onchange="previewSelectedImage(this)" />
                <button type="button" class="btn-change-photo" onclick="document.getElementById('<%= fuProfilePhoto.ClientID %>').click()">
                    <i class="fa-solid fa-camera"></i> Change Photo
                </button>
            </div>

            <!-- 2-Column Fields Grid -->
            <div class="form-grid-2col">
                <div class="field-group">
                    <label>Full Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="input-control" placeholder="Rohan Mehta"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" 
                        ErrorMessage="Full name is required." CssClass="validator-error" Display="Dynamic" ValidationGroup="vgProfile"></asp:RequiredFieldValidator>
                </div>

                <div class="field-group">
                    <label>Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="input-control" placeholder="rohan.mehta@example.com" ReadOnly="true"></asp:TextBox>
                </div>

                <div class="field-group">
                    <label>Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="input-control" placeholder="+91 98765 43210"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" 
                        ErrorMessage="Phone number is required." CssClass="validator-error" Display="Dynamic" ValidationGroup="vgProfile"></asp:RequiredFieldValidator>
                </div>

                <div></div>

                <div class="field-group">
                    <label>City</label>
                    <asp:TextBox ID="txtCity" runat="server" CssClass="input-control" placeholder="Bangalore"></asp:TextBox>
                </div>

                <div class="field-group">
                    <label>State</label>
                    <asp:TextBox ID="txtState" runat="server" CssClass="input-control" placeholder="Karnataka"></asp:TextBox>
                </div>
            </div>

            <!-- About Me Single Row -->
            <div class="form-group-single">
                <label>About Me</label>
                <asp:TextBox ID="txtAbout" runat="server" TextMode="MultiLine" CssClass="input-control" 
                    placeholder="I am a property owner and love providing comfortable and safe spaces for great tenants."></asp:TextBox>
            </div>

            <!-- Save Action -->
            <div class="card-actions-row">
                <asp:Button ID="btnSaveChanges" runat="server" Text="Save Changes" CssClass="btn-save-changes" ValidationGroup="vgProfile" OnClick="btnSaveChanges_Click" />
            </div>
        </asp:Panel>

        <!-- Change Password Panel -->
        <asp:Panel ID="pnlChangePassword" runat="server" Visible="false" CssClass="profile-card">
            <h2>Change Password</h2>

            <div class="form-group-single" style="max-width: 480px;">
                <label>Current Password</label>
                <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" CssClass="input-control" placeholder="Enter current password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvCurrent" runat="server" ControlToValidate="txtCurrentPassword" 
                    ErrorMessage="Current password is required." CssClass="validator-error" Display="Dynamic" ValidationGroup="vgPass"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group-single" style="max-width: 480px;">
                <label>New Password</label>
                <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="input-control" placeholder="Enter new password (min. 6 characters)"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvNew" runat="server" ControlToValidate="txtNewPassword" 
                    ErrorMessage="New password is required." CssClass="validator-error" Display="Dynamic" ValidationGroup="vgPass"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group-single" style="max-width: 480px;">
                <label>Confirm New Password</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="input-control" placeholder="Re-enter new password"></asp:TextBox>
                <asp:CompareValidator ID="cvPass" runat="server" ControlToCompare="txtNewPassword" ControlToValidate="txtConfirmPassword" 
                    ErrorMessage="Passwords do not match." CssClass="validator-error" Display="Dynamic" ValidationGroup="vgPass"></asp:CompareValidator>
            </div>

            <div class="card-actions-row">
                <asp:Button ID="btnUpdatePassword" runat="server" Text="Update Password" CssClass="btn-save-changes" 
                    ValidationGroup="vgPass" OnClick="btnUpdatePassword_Click" />
            </div>
        </asp:Panel>

    </div>

    <script type="text/javascript">
        function previewSelectedImage(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    document.getElementById('<%= imgAvatarPreview.ClientID %>').src = e.target.result;
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</asp:Content>
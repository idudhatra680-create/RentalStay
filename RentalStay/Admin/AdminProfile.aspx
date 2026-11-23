<%@ Page Title="Admin Profile" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="AdminProfile.aspx.cs" Inherits="RentalStay.Admin.AdminProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-page-container {
            width: 100%;
            max-width: 1000px;
            margin: 0;
            padding: 0;
        }

        /* Page Header */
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

        /* Profile Card */
        .profile-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 32px 36px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            margin-bottom: 40px;
        }

        .card-heading {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            padding-bottom: 18px;
            border-bottom: 1px solid #f1f5f9;
            margin-bottom: 28px;
        }

        /* Form Grid */
        .profile-form-grid {
            display: grid;
            grid-template-columns: 240px 1fr;
            gap: 40px;
            align-items: start;
        }

        /* Avatar Upload Left Column */
        .avatar-column {
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
        }

        .avatar-circle-preview {
            width: 130px;
            height: 130px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid #f1f5f9;
            margin-bottom: 18px;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.06);
        }

        .btn-change-photo {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 18px;
            border-radius: 8px;
            border: 1px solid #86efac;
            background: #ffffff;
            color: #16a34a;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s;
            margin-bottom: 12px;
        }

        .btn-change-photo:hover {
            background: #f0fdf4;
            border-color: #16a34a;
        }

        .upload-notes {
            font-size: 11px;
            color: #94a3b8;
            line-height: 1.5;
            max-width: 190px;
        }

        /* Inputs Right Column */
        .inputs-column {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .form-field-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .field-label {
            font-size: 12px;
            font-weight: 700;
            color: #334155;
        }

        .input-icon-box {
            position: relative;
            width: 100%;
        }

        .input-icon-box i {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 14px;
        }

        .input-control {
            width: 100%;
            padding: 10px 14px 10px 40px;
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

        .input-control[readonly] {
            background-color: #f8fafc;
            color: #64748b;
            cursor: not-allowed;
        }

        textarea.input-control-plain {
            width: 100%;
            padding: 12px 14px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            color: #0f172a;
            outline: none;
            background: #ffffff;
            resize: vertical;
            min-height: 110px;
            transition: border-color 0.2s;
        }

        textarea.input-control-plain:focus {
            border-color: var(--primary);
        }

        .counter-row {
            display: flex;
            justify-content: flex-end;
            font-size: 11px;
            color: #94a3b8;
            margin-top: 4px;
        }

        /* Footer Action Buttons */
        .card-footer-actions {
            display: flex;
            align-items: center;
            justify-content: flex-end;
            gap: 12px;
            padding-top: 24px;
            border-top: 1px solid #f1f5f9;
            margin-top: 28px;
        }

        .btn-cancel {
            padding: 10px 24px;
            border-radius: 8px;
            border: 1px solid transparent;
            background: transparent;
            color: #475569;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer;
            transition: color 0.2s;
        }

        .btn-cancel:hover {
            color: #0f172a;
        }

        .btn-save-changes {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 24px;
            border-radius: 8px;
            border: none;
            background: var(--primary);
            color: #ffffff;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-save-changes:hover {
            background: var(--primary-dark);
        }

        /* Alert notifications */
        .notification-card {
            padding: 12px 18px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .notif-success {
            background: #f0fdf4;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        .notif-danger {
            background: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="profile-page-container">
        
        <!-- Page Title & Subtitle -->
        <div class="page-header-row">
            <h1>Admin Profile</h1>
            <p>Manage your personal information and account settings.</p>
        </div>

        <asp:Panel ID="pnlAlert" runat="server" Visible="false">
            <asp:Label ID="lblAlertMsg" runat="server"></asp:Label>
        </asp:Panel>

        <!-- Profile Form Card -->
        <div class="profile-card">
            <div class="card-heading">Profile Information</div>

            <div class="profile-form-grid">
                
                <!-- Left Column: Avatar & Photo Trigger -->
                <div class="avatar-column">
                    <asp:Image ID="imgAdminAvatar" runat="server" CssClass="avatar-circle-preview" 
                        ImageUrl="https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?auto=format&fit=crop&w=300&q=80" />

                    <asp:FileUpload ID="fuAdminPhoto" runat="server" Style="display: none;" onchange="previewAvatar(this)" />
                    <button type="button" class="btn-change-photo" onclick="document.getElementById('<%= fuAdminPhoto.ClientID %>').click()">
                        <i class="fa-solid fa-arrow-up-from-bracket"></i> Change Photo
                    </button>

                    <div class="upload-notes">
                        Allowed formats: JPG, PNG, GIF.<br />Max size: 2MB.
                    </div>
                </div>

                <!-- Right Column: Profile Inputs -->
                <div class="inputs-column">
                    
                    <!-- Full Name -->
                    <div class="form-field-group">
                        <label class="field-label">Full Name</label>
                        <div class="input-icon-box">
                            <i class="fa-regular fa-user"></i>
                            <asp:TextBox ID="txtFullName" runat="server" CssClass="input-control" placeholder="Admin User"></asp:TextBox>
                        </div>
                    </div>

                    <!-- Email Address -->
                    <div class="form-field-group">
                        <label class="field-label">Email Address</label>
                        <div class="input-icon-box">
                            <i class="fa-regular fa-envelope"></i>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-control" placeholder="admin@rentmaster.com" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>

                    <!-- Phone Number -->
                    <div class="form-field-group">
                        <label class="field-label">Phone Number</label>
                        <div class="input-icon-box">
                            <i class="fa-solid fa-phone"></i>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="input-control" placeholder="+91 98756 45831"></asp:TextBox>
                        </div>
                    </div>

                    <!-- About Me (Bio) -->
                    <div class="form-field-group">
                        <label class="field-label">About Me (Bio)</label>
                        <asp:TextBox ID="txtBio" runat="server" TextMode="MultiLine" CssClass="input-control-plain" 
                            placeholder="Briefly describe your role and responsibilities..." MaxLength="250" onkeyup="updateBioCount(this)"></asp:TextBox>
                        <div class="counter-row">
                            <span id="lblCharCount">0</span>/250 characters
                        </div>
                    </div>

                </div>

            </div>

            <!-- Footer Buttons -->
            <div class="card-footer-actions">
                <a href='<%= ResolveUrl("~/Admin/AdminDashboard.aspx") %>' class="btn-cancel">Cancel</a>
                <asp:LinkButton ID="btnSaveChanges" runat="server" CssClass="btn-save-changes" OnClick="btnSaveChanges_Click">
                    <i class="fa-regular fa-floppy-disk"></i> Save Changes
                </asp:LinkButton>
            </div>
        </div>

    </div>

    <script type="text/javascript">
        function previewAvatar(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    document.getElementById('<%= imgAdminAvatar.ClientID %>').src = e.target.result;
                };
                reader.readAsDataURL(input.files[0]);
            }
        }

        function updateBioCount(field) {
            document.getElementById('lblCharCount').innerText = field.value.length;
        }

        window.onload = function () {
            var bio = document.getElementById('<%= txtBio.ClientID %>');
            if (bio) {
                document.getElementById('lblCharCount').innerText = bio.value.length;
            }
        };
    </script>
</asp:Content>
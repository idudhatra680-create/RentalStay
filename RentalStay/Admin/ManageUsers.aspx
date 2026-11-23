<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="RentalStay.Admin.ManageUsers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .users-page-container {
            width: 100%;
            max-width: 100%;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        /* Top Header Row */
        .page-header-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
            flex-wrap: wrap;
            gap: 16px;
        }

        .header-title-meta h1 {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .header-title-meta p {
            font-size: 13px;
            color: #64748b;
        }

        /* Header Right Controls */
        .header-controls {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .search-box {
            position: relative;
            width: 320px;
        }

        .search-box input {
            width: 100%;
            padding: 10px 42px 10px 14px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            color: #1e293b;
            outline: none;
            background: #ffffff;
            box-sizing: border-box;
            transition: border-color 0.2s;
        }

        .search-box input:focus {
            border-color: var(--primary);
        }

        .search-btn-icon {
            position: absolute;
            right: 8px;
            top: 50%;
            transform: translateY(-50%);
            border: none;
            background: none;
            color: #64748b;
            padding: 6px 10px;
            font-size: 14px;
        }

        .btn-add-user {
            background-color: var(--primary);
            color: #ffffff;
            padding: 10px 18px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            border: none;
            cursor: pointer;
            transition: background 0.2s;
            white-space: nowrap;
        }

        .btn-add-user:hover {
            background-color: var(--primary-dark);
        }

        /* Notification Alert Banner */
        .alert-box {
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 18px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .alert-error {
            background-color: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }

        .alert-success {
            background-color: #f0fdf4;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        /* Table Card Container */
        .table-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            overflow-x: auto;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            width: 100%;
            box-sizing: border-box;
        }

        .users-table {
            width: 100%;
            min-width: 950px;
            border-collapse: collapse;
            text-align: left;
        }

        .users-table th {
            background: #f8fafc;
            padding: 16px 18px;
            font-size: 12px;
            font-weight: 700;
            color: #64748b;
            border-bottom: 1px solid var(--border);
            white-space: nowrap;
        }

        .users-table td {
            padding: 16px 18px;
            font-size: 13px;
            color: #334155;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            white-space: nowrap;
        }

        .users-table tr:last-child td {
            border-bottom: none;
        }

        .users-table tr:hover {
            background-color: #fafbfc;
        }

        /* User Avatar Elements */
        .user-name-cell {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .user-avatar-circle {
            width: 38px;
            height: 38px;
            min-width: 38px;
            border-radius: 50%;
            object-fit: cover;
            border: 1px solid var(--border);
        }

        /* Dynamic Initial Avatar if no image uploaded */
        .user-avatar-initial {
            width: 38px;
            height: 38px;
            min-width: 38px;
            border-radius: 50%;
            background: #196f3d;
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 15px;
            font-weight: 700;
            text-transform: uppercase;
        }

        .user-name-text {
            font-size: 13px;
            font-weight: 700;
            color: #0f172a;
        }

        .badge-pill {
            display: inline-block;
            padding: 3px 12px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 700;
            text-align: center;
        }

        .role-user {
            background-color: #eff6ff;
            color: #2563eb;
        }

        .role-owner {
            background-color: #f0fdf4;
            color: #16a34a;
        }

        .status-active {
            background-color: #dcfce7;
            color: #15803d;
        }

        .status-inactive {
            background-color: #fee2e2;
            color: #b91c1c;
        }

        .actions-cell {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-action {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            border: 1px solid var(--border);
            background: #ffffff;
            transition: all 0.2s;
        }

        .btn-edit {
            color: #475569;
            border-color: #cbd5e1;
        }

        .btn-edit:hover {
            border-color: var(--primary);
            color: var(--primary);
        }

        .btn-deactivate {
            color: #ef4444;
            border-color: #fecaca;
        }

        .btn-deactivate:hover {
            background-color: #fef2f2;
        }

        .btn-activate {
            color: #16a34a;
            border-color: #bbf7d0;
        }

        .btn-activate:hover {
            background-color: #f0fdf4;
        }

        /* Modal Styles */
        .modal-backdrop {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(15, 23, 42, 0.45);
            backdrop-filter: blur(2px);
            z-index: 99999;
            align-items: center;
            justify-content: center;
        }

        .modal-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 28px;
            width: 90%;
            max-width: 480px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
            animation: modalFade 0.2s ease-out;
        }

        @keyframes modalFade {
            from { opacity: 0; transform: scale(0.96); }
            to { opacity: 1; transform: scale(1); }
        }

        .modal-card h3 {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 18px;
        }

        .modal-field {
            display: flex;
            flex-direction: column;
            gap: 4px;
            margin-bottom: 14px;
        }

        .modal-field label {
            font-size: 12px;
            font-weight: 600;
            color: #334155;
        }

        .modal-field input, .modal-field select {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            box-sizing: border-box;
            outline: none;
            transition: border-color 0.2s;
        }

        .modal-field input:focus, .modal-field select:focus {
            border-color: var(--primary);
        }

        /* Client-side Validation Error Text */
        .field-validation-error {
            font-size: 11px;
            font-weight: 600;
            color: #ef4444;
            display: none;
            margin-top: 2px;
        }

        .input-error {
            border-color: #ef4444 !important;
        }

        .modal-actions {
            display: flex;
            align-items: center;
            justify-content: flex-end;
            gap: 12px;
            margin-top: 22px;
        }

        .btn-modal-cancel {
            padding: 9px 18px;
            border-radius: 8px;
            border: 1px solid var(--border);
            background: #ffffff;
            color: #475569;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
        }

        .btn-modal-save {
            padding: 9px 22px;
            border-radius: 8px;
            border: none;
            background: var(--primary);
            color: #ffffff;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
        }

        .empty-users-box {
            padding: 60px 20px;
            text-align: center;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="users-page-container">
        
        <!-- Header Row -->
        <div class="page-header-row">
            <div class="header-title-meta">
                <h1>Manage Users</h1>
                <p>View, edit and manage all users in the system.</p>
            </div>

            <div class="header-controls">
                <div class="search-box">
                    <asp:TextBox ID="txtSearchUser" runat="server" onkeyup="filterUsersTableLive()" placeholder="Search users by name, email or phone..."></asp:TextBox>
                    <span class="search-btn-icon"><i class="fa-solid fa-magnifying-glass"></i></span>
                </div>

                <button type="button" class="btn-add-user" onclick="openAddModal()">
                    <i class="fa-solid fa-plus"></i> Add New User
                </button>
            </div>
        </div>

        <!-- Alert Notification Banner -->
        <asp:Panel ID="pnlStatusMsg" runat="server" Visible="false" CssClass="alert-box alert-success">
            <asp:Label ID="lblStatusMsg" runat="server"></asp:Label>
        </asp:Panel>

        <!-- Users Table -->
        <div class="table-card">
            <!-- Client-side No Results Banner -->
            <div id="noMatchBox" class="empty-users-box" style="display: none;">
                <i class="fa-solid fa-users-slash" style="font-size: 42px; color: #94a3b8; margin-bottom: 12px;"></i>
                <h3 style="font-size: 16px; color: #1e293b; margin-bottom: 6px;">No users found</h3>
                <p style="font-size: 13px; color: #64748b;">No user records match your live search term.</p>
            </div>

            <asp:Panel ID="pnlNoUsers" runat="server" Visible="false" CssClass="empty-users-box">
                <i class="fa-solid fa-users-slash" style="font-size: 42px; color: #94a3b8; margin-bottom: 12px;"></i>
                <h3 style="font-size: 16px; color: #1e293b; margin-bottom: 6px;">No users in database</h3>
                <p style="font-size: 13px; color: #64748b;">There are currently no users created.</p>
            </asp:Panel>

            <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
                <HeaderTemplate>
                    <table class="users-table" id="tblUsersTable">
                        <thead>
                            <tr>
                                <th style="width: 50px;">#</th>
                                <th>User Name</th>
                                <th>Email Address</th>
                                <th>Phone Number</th>
                                <th>User Type</th>
                                <th>Status</th>
                                <th>Joined On</th>
                                <th style="min-width: 200px;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr class="user-row">
                        <td class="row-index"><%# Container.ItemIndex + 1 %></td>
                        <td>
                            <div class="user-name-cell">
                                <!-- Dynamic Avatar: Render Image if exists, else first-letter circle -->
                                <%# GetUserAvatarHtml(Eval("ProfileImage"), Eval("FullName")) %>
                                <span class="user-name-text search-col"><%# Eval("FullName") %></span>
                            </div>
                        </td>
                        <td class="search-col"><%# Eval("Email") %></td>
                        <td class="search-col"><%# Eval("Phone") %></td>
                        <td class="search-col">
                            <span class='<%# "badge-pill " + (Eval("Role").ToString().ToLower() == "owner" ? "role-owner" : "role-user") %>'>
                                <%# Eval("Role") %>
                            </span>
                        </td>
                        <td>
                            <span class='<%# "badge-pill " + (Eval("Status").ToString().ToLower() == "active" ? "status-active" : "status-inactive") %>'>
                                <%# Eval("Status") %>
                            </span>
                        </td>
                        <td><%# Eval("CreatedAt", "{0:dd MMM yyyy}") %></td>
                        <td>
                            <div class="actions-cell">
                                <!-- Trigger Edit Modal -->
                                <button type="button" class="btn-action btn-edit" 
                                    onclick='openEditModal("<%# Eval("UserId") %>", "<%# Eval("FullName") %>", "<%# Eval("Email") %>", "<%# Eval("Phone") %>", "<%# Eval("Role") %>")'>
                                    <i class="fa-regular fa-pen-to-square"></i> Edit
                                </button>

                                <!-- Server-side Deactivate/Activate Toggle Command -->
                                <asp:LinkButton ID="btnToggleStatus" runat="server" 
                                    CssClass='<%# "btn-action " + (Eval("Status").ToString().ToLower() == "active" ? "btn-deactivate" : "btn-activate") %>'
                                    CommandName="ToggleStatus" 
                                    CommandArgument='<%# Eval("UserId") + ";" + Eval("Status") %>'>
                                    <i class='<%# Eval("Status").ToString().ToLower() == "active" ? "fa-solid fa-user-xmark" : "fa-solid fa-user-check" %>'></i>
                                    <%# Eval("Status").ToString().ToLower() == "active" ? "Deactivate" : "Activate" %>
                                </asp:LinkButton>
                            </div>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>

    </div>

    <!-- Hidden Field for Modal state -->
    <input type="hidden" id="hfUserId" name="hfUserId" value="0" />

    <!-- Add / Edit Modal with Validation Messages -->
    <div id="userModal" class="modal-backdrop">
        <div class="modal-card">
            <h3 id="modalHeading">Add New User</h3>

            <!-- Full Name Field -->
            <div class="modal-field">
                <label>Full Name <span style="color: #ef4444;">*</span></label>
                <asp:TextBox ID="txtModalFullName" runat="server" placeholder="e.g. John Doe"></asp:TextBox>
                <span id="errFullName" class="field-validation-error">Please enter full name.</span>
            </div>

            <!-- Email Address Field -->
            <div class="modal-field">
                <label>Email Address <span style="color: #ef4444;">*</span></label>
                <asp:TextBox ID="txtModalEmail" runat="server" placeholder="e.g. user@example.com"></asp:TextBox>
                <span id="errEmail" class="field-validation-error">Please enter a valid email address.</span>
            </div>

            <!-- Phone Number Field -->
            <div class="modal-field">
                <label>Phone Number <span style="color: #ef4444;">*</span></label>
                <asp:TextBox ID="txtModalPhone" runat="server" placeholder="e.g. 9876543210"></asp:TextBox>
                <span id="errPhone" class="field-validation-error">Please enter a valid 10-digit mobile number.</span>
            </div>

            <!-- User Type Dropdown -->
            <div class="modal-field">
                <label>User Type</label>
                <select id="ddlUserRole" name="ddlUserRole">
                    <option value="User">User</option>
                    <option value="Owner">Owner</option>
                </select>
            </div>

            <div class="modal-actions">
                <button type="button" class="btn-modal-cancel" onclick="closeUserModal()">Cancel</button>
                <asp:Button ID="btnSaveUserModal" runat="server" Text="Save User" CssClass="btn-modal-save" 
                    OnClientClick="return validateUserForm();" OnClick="btnSaveUserModal_Click" />
            </div>
        </div>
    </div>

    <script type="text/javascript">
        // Real-Time Live Search without Page Reload
        function filterUsersTableLive() {
            var input = document.getElementById('<%= txtSearchUser.ClientID %>');
            var filter = input.value.toLowerCase().trim();
            var table = document.getElementById("tblUsersTable");
            if (!table) return;

            var rows = table.getElementsByClassName("user-row");
            var visibleCount = 0;

            for (var i = 0; i < rows.length; i++) {
                var textContent = rows[i].innerText.toLowerCase();
                if (textContent.indexOf(filter) > -1) {
                    rows[i].style.display = "";
                    visibleCount++;
                } else {
                    rows[i].style.display = "none";
                }
            }

            var noMatchBox = document.getElementById("noMatchBox");
            if (noMatchBox) {
                if (visibleCount === 0 && rows.length > 0) {
                    noMatchBox.style.display = "block";
                    table.style.display = "none";
                } else {
                    noMatchBox.style.display = "none";
                    table.style.display = "";
                }
            }
        }

        // Open Modal for Adding New User
        function openAddModal() {
            resetValidationErrors();
            document.getElementById('hfUserId').value = "0";
            document.getElementById('modalHeading').innerText = "Add New User";
            document.getElementById('<%= txtModalFullName.ClientID %>').value = "";
            document.getElementById('<%= txtModalEmail.ClientID %>').value = "";
            document.getElementById('<%= txtModalPhone.ClientID %>').value = "";
            document.getElementById('ddlUserRole').value = "User";
            document.getElementById('userModal').style.display = 'flex';
        }

        // Open Modal for Editing User
        function openEditModal(userId, fullName, email, phone, role) {
            resetValidationErrors();
            document.getElementById('hfUserId').value = userId;
            document.getElementById('modalHeading').innerText = "Edit User";
            document.getElementById('<%= txtModalFullName.ClientID %>').value = fullName;
            document.getElementById('<%= txtModalEmail.ClientID %>').value = email;
            document.getElementById('<%= txtModalPhone.ClientID %>').value = phone;
            document.getElementById('ddlUserRole').value = role ? role : "User";
            document.getElementById('userModal').style.display = 'flex';
        }

        function closeUserModal() {
            document.getElementById('userModal').style.display = 'none';
        }

        // Form Validation on Save Click
        function validateUserForm() {
            resetValidationErrors();
            var isValid = true;

            var nameInput = document.getElementById('<%= txtModalFullName.ClientID %>');
            var emailInput = document.getElementById('<%= txtModalEmail.ClientID %>');
            var phoneInput = document.getElementById('<%= txtModalPhone.ClientID %>');

            // Validate Full Name
            if (nameInput.value.trim() === "") {
                document.getElementById('errFullName').style.display = "block";
                nameInput.classList.add("input-error");
                isValid = false;
            }

            // Validate Email format
            var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (emailInput.value.trim() === "" || !emailPattern.test(emailInput.value.trim())) {
                document.getElementById('errEmail').style.display = "block";
                emailInput.classList.add("input-error");
                isValid = false;
            }

            // Validate Phone number (Must contain at least 10 digits)
            var cleanPhone = phoneInput.value.replace(/[^0-9]/g, '');
            if (cleanPhone.length < 10) {
                document.getElementById('errPhone').style.display = "block";
                phoneInput.classList.add("input-error");
                isValid = false;
            }

            return isValid;
        }

        function resetValidationErrors() {
            var errors = document.getElementsByClassName('field-validation-error');
            for (var i = 0; i < errors.length; i++) {
                errors[i].style.display = "none";
            }
            var inputs = document.querySelectorAll('.modal-field input');
            for (var j = 0; j < inputs.length; j++) {
                inputs[j].classList.remove("input-error");
            }
        }

        window.onclick = function (event) {
            var modal = document.getElementById('userModal');
            if (event.target == modal) {
                closeUserModal();
            }
        };
    </script>
</asp:Content>
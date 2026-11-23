<%@ Page Title="Manage Owners" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageOwners.aspx.cs" Inherits="RentalStay.Admin.ManageOwners" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .owners-page-container {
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

        .btn-add-owner {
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

        .btn-add-owner:hover {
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

        .owners-table {
            width: 100%;
            min-width: 900px;
            border-collapse: collapse;
            text-align: left;
        }

        .owners-table th {
            background: #f8fafc;
            padding: 16px 18px;
            font-size: 12px;
            font-weight: 700;
            color: #64748b;
            border-bottom: 1px solid var(--border);
            white-space: nowrap;
        }

        .owners-table td {
            padding: 16px 18px;
            font-size: 13px;
            color: #334155;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            white-space: nowrap;
        }

        .owners-table tr:last-child td {
            border-bottom: none;
        }

        .owners-table tr:hover {
            background-color: #fafbfc;
        }

        .owner-cell {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .owner-avatar-circle {
            width: 38px;
            height: 38px;
            min-width: 38px;
            border-radius: 50%;
            object-fit: cover;
            border: 1px solid var(--border);
        }

        .owner-avatar-initial {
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

        .owner-name-text {
            font-size: 13px;
            font-weight: 700;
            color: #0f172a;
        }

        /* Status Pills */
        .status-pill {
            display: inline-block;
            padding: 3px 12px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 700;
            text-align: center;
        }

        .status-active {
            background-color: #dcfce7;
            color: #15803d;
        }

        .status-inactive {
            background-color: #fee2e2;
            color: #b91c1c;
        }

        /* Actions Column */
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

        .modal-field input {
            width: 100%;
            padding: 9px 12px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            box-sizing: border-box;
            outline: none;
            transition: border-color 0.2s;
        }

        .modal-field input:focus {
            border-color: var(--primary);
        }

        /* Form Validation Errors */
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

        .empty-owners-box {
            padding: 60px 20px;
            text-align: center;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="owners-page-container">
        
        <!-- Header Row -->
        <div class="page-header-row">
            <div class="header-title-meta">
                <h1>Manage Owners</h1>
                <p>View and manage all property owners in the system.</p>
            </div>

            <div class="header-controls">
                <div class="search-box">
                    <asp:TextBox ID="txtSearchOwner" runat="server" onkeyup="filterOwnersTableLive()" placeholder="Search owners by name, email or phone..."></asp:TextBox>
                    <span class="search-btn-icon"><i class="fa-solid fa-magnifying-glass"></i></span>
                </div>

                <button type="button" class="btn-add-owner" onclick="openAddOwnerModal()">
                    <i class="fa-solid fa-plus"></i> Add New Owner
                </button>
            </div>
        </div>

        <!-- Alert Notification Panel -->
        <asp:Panel ID="pnlStatusMsg" runat="server" Visible="false" CssClass="alert-box alert-success">
            <asp:Label ID="lblStatusMsg" runat="server"></asp:Label>
        </asp:Panel>

        <!-- Owners Table -->
        <div class="table-card">
            <!-- Client-side No Match Message -->
            <div id="noMatchBox" class="empty-owners-box" style="display: none;">
                <i class="fa-solid fa-user-slash" style="font-size: 42px; color: #94a3b8; margin-bottom: 12px;"></i>
                <h3 style="font-size: 16px; color: #1e293b; margin-bottom: 6px;">No owners found</h3>
                <p style="font-size: 13px; color: #64748b;">No property owner records match your search criteria.</p>
            </div>

            <asp:Panel ID="pnlNoOwners" runat="server" Visible="false" CssClass="empty-owners-box">
                <i class="fa-solid fa-user-slash" style="font-size: 42px; color: #94a3b8; margin-bottom: 12px;"></i>
                <h3 style="font-size: 16px; color: #1e293b; margin-bottom: 6px;">No owners in database</h3>
                <p style="font-size: 13px; color: #64748b;">No property owner records found.</p>
            </asp:Panel>

            <asp:Repeater ID="rptOwners" runat="server" OnItemCommand="rptOwners_ItemCommand">
                <HeaderTemplate>
                    <table class="owners-table" id="tblOwnersTable">
                        <thead>
                            <tr>
                                <th style="width: 50px;">#</th>
                                <th>Owner Details</th>
                                <th>Email Address</th>
                                <th>Phone Number</th>
                                <th>Status</th>
                                <th>Joined On</th>
                                <th style="min-width: 190px;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr class="owner-row">
                        <td class="row-index"><%# Container.ItemIndex + 1 %></td>
                        <td>
                            <div class="owner-cell">
                                <%# GetOwnerAvatarHtml(Eval("ProfileImage"), Eval("FullName")) %>
                                <span class="owner-name-text search-col"><%# Eval("FullName") %></span>
                            </div>
                        </td>
                        <td class="search-col"><%# Eval("Email") %></td>
                        <td class="search-col"><%# Eval("Phone") %></td>
                        <td>
                            <span class='<%# "status-pill " + (Eval("Status").ToString().ToLower() == "active" ? "status-active" : "status-inactive") %>'>
                                <%# Eval("Status") %>
                            </span>
                        </td>
                        <td><%# Eval("CreatedAt", "{0:dd MMM yyyy}") %></td>
                        <td>
                            <div class="actions-cell">
                                <!-- Trigger Edit Modal -->
                                <button type="button" class="btn-action btn-edit" 
                                    onclick='openEditOwnerModal("<%# Eval("UserId") %>", "<%# Eval("FullName") %>", "<%# Eval("Email") %>", "<%# Eval("Phone") %>")'>
                                    <i class="fa-regular fa-pen-to-square"></i> Edit
                                </button>

                                <!-- Activate / Deactivate Toggle -->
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

    <!-- Hidden Field using standard HTML input for reliable state across postback -->
    <input type="hidden" id="hfOwnerId" name="hfOwnerId" value="0" />

    <!-- Add/Edit Owner Modal Dialog -->
    <div id="ownerModal" class="modal-backdrop">
        <div class="modal-card">
            <h3 id="modalOwnerHeading">Add New Owner</h3>

            <div class="modal-field">
                <label>Full Name <span style="color: #ef4444;">*</span></label>
                <asp:TextBox ID="txtModalOwnerName" runat="server" placeholder="e.g. Rohan Mehta"></asp:TextBox>
                <span id="errOwnerName" class="field-validation-error">Please enter owner full name.</span>
            </div>

            <div class="modal-field">
                <label>Email Address <span style="color: #ef4444;">*</span></label>
                <asp:TextBox ID="txtModalOwnerEmail" runat="server" placeholder="e.g. owner@example.com"></asp:TextBox>
                <span id="errOwnerEmail" class="field-validation-error">Please enter a valid email address.</span>
            </div>

            <div class="modal-field">
                <label>Phone Number <span style="color: #ef4444;">*</span></label>
                <asp:TextBox ID="txtModalOwnerPhone" runat="server" placeholder="e.g. 9876543210"></asp:TextBox>
                <span id="errOwnerPhone" class="field-validation-error">Please enter a valid 10-digit phone number.</span>
            </div>

            <div class="modal-actions">
                <button type="button" class="btn-modal-cancel" onclick="closeOwnerModal()">Cancel</button>
                <asp:Button ID="btnSaveOwnerModal" runat="server" Text="Save Owner" CssClass="btn-modal-save" 
                    OnClientClick="return validateOwnerForm();" OnClick="btnSaveOwnerModal_Click" />
            </div>
        </div>
    </div>

    <script type="text/javascript">
        // Real-Time Live Search without Page Refresh
        function filterOwnersTableLive() {
            var input = document.getElementById('<%= txtSearchOwner.ClientID %>');
            var filter = input.value.toLowerCase().trim();
            var table = document.getElementById("tblOwnersTable");
            if (!table) return;

            var rows = table.getElementsByClassName("owner-row");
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

        function openAddOwnerModal() {
            resetOwnerValidationErrors();
            document.getElementById('hfOwnerId').value = "0";
            document.getElementById('modalOwnerHeading').innerText = "Add New Owner";
            document.getElementById('<%= txtModalOwnerName.ClientID %>').value = "";
            document.getElementById('<%= txtModalOwnerEmail.ClientID %>').value = "";
            document.getElementById('<%= txtModalOwnerPhone.ClientID %>').value = "";
            document.getElementById('ownerModal').style.display = 'flex';
        }

        function openEditOwnerModal(ownerId, fullName, email, phone) {
            resetOwnerValidationErrors();
            document.getElementById('hfOwnerId').value = ownerId;
            document.getElementById('modalOwnerHeading').innerText = "Edit Owner";
            document.getElementById('<%= txtModalOwnerName.ClientID %>').value = fullName;
            document.getElementById('<%= txtModalOwnerEmail.ClientID %>').value = email;
            document.getElementById('<%= txtModalOwnerPhone.ClientID %>').value = phone;
            document.getElementById('ownerModal').style.display = 'flex';
        }

        function closeOwnerModal() {
            document.getElementById('ownerModal').style.display = 'none';
        }

        function validateOwnerForm() {
            resetOwnerValidationErrors();
            var isValid = true;

            var nameInput = document.getElementById('<%= txtModalOwnerName.ClientID %>');
            var emailInput = document.getElementById('<%= txtModalOwnerEmail.ClientID %>');
            var phoneInput = document.getElementById('<%= txtModalOwnerPhone.ClientID %>');

            // Validate Full Name
            if (nameInput.value.trim() === "") {
                document.getElementById('errOwnerName').style.display = "block";
                nameInput.classList.add("input-error");
                isValid = false;
            }

            // Validate Email pattern
            var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (emailInput.value.trim() === "" || !emailPattern.test(emailInput.value.trim())) {
                document.getElementById('errOwnerEmail').style.display = "block";
                emailInput.classList.add("input-error");
                isValid = false;
            }

            // Validate 10-digit Phone Number
            var cleanPhone = phoneInput.value.replace(/[^0-9]/g, '');
            if (cleanPhone.length < 10) {
                document.getElementById('errOwnerPhone').style.display = "block";
                phoneInput.classList.add("input-error");
                isValid = false;
            }

            return isValid;
        }

        function resetOwnerValidationErrors() {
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
            var modal = document.getElementById('ownerModal');
            if (event.target == modal) {
                closeOwnerModal();
            }
        };
    </script>
</asp:Content>
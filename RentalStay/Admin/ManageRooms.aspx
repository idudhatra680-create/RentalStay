<%@ Page Title="Manage Rooms" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageRooms.aspx.cs" Inherits="RentalStay.Admin.ManageRooms" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .manage-rooms-container {
            width: 100%;
            max-width: 100%;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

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

        .header-controls {
            display: flex;
            align-items: center;
            gap: 12px;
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

        .filter-dropdown {
            padding: 10px 14px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            color: #475569;
            background: #ffffff;
            outline: none;
            cursor: pointer;
            transition: border-color 0.2s;
        }

        .filter-dropdown:focus {
            border-color: var(--primary);
        }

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

        .table-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            overflow-x: auto;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            width: 100%;
            box-sizing: border-box;
        }

        .rooms-table {
            width: 100%;
            min-width: 950px;
            border-collapse: collapse;
            text-align: left;
        }

        .rooms-table th {
            background: #f8fafc;
            padding: 16px 18px;
            font-size: 12px;
            font-weight: 700;
            color: #64748b;
            border-bottom: 1px solid var(--border);
            white-space: nowrap;
        }

        .rooms-table td {
            padding: 16px 18px;
            font-size: 13px;
            color: #334155;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            white-space: nowrap;
        }

        .rooms-table tr:last-child td {
            border-bottom: none;
        }

        .rooms-table tr:hover {
            background-color: #fafbfc;
        }

        .room-meta-cell {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .room-thumb-img {
            width: 60px;
            height: 44px;
            min-width: 60px;
            border-radius: 8px;
            object-fit: cover;
            border: 1px solid var(--border);
        }

        .room-thumb-initial {
            width: 60px;
            height: 44px;
            min-width: 60px;
            border-radius: 8px;
            background: #eafaf1;
            color: #196f3d;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            font-weight: 700;
            border: 1px solid #bbf7d0;
        }

        .room-text-info h4 {
            font-size: 13px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 2px;
        }

        .room-text-info p {
            font-size: 11px;
            color: #94a3b8;
        }

        .rent-amount {
            color: #16a34a;
            font-weight: 800;
            font-size: 13px;
        }

        .status-pill {
            display: inline-block;
            padding: 3px 12px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 700;
            text-align: center;
            min-width: 82px;
        }

        .status-approved {
            background-color: #dcfce7;
            color: #15803d;
        }

        .status-pending {
            background-color: #e0f2fe;
            color: #0284c7;
        }

        .status-rejected {
            background-color: #fee2e2;
            color: #b91c1c;
        }

        .actions-cell {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-table-action {
            display: inline-flex;
            align-items: center;
            gap: 5px;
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

        .btn-action-view {
            color: #0284c7;
            border-color: #bae6fd;
        }

        .btn-action-view:hover {
            background-color: #f0f9ff;
        }

        .btn-action-approve {
            color: #16a34a;
            border-color: #86efac;
        }

        .btn-action-approve:hover {
            background-color: #f0fdf4;
        }

        .btn-action-reject {
            color: #d97706;
            border-color: #fde68a;
        }

        .btn-action-reject:hover {
            background-color: #fffbeb;
        }

        .btn-action-remove {
            color: #ef4444;
            border-color: #fca5a5;
        }

        .btn-action-remove:hover {
            background-color: #fef2f2;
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

        .modal-content-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 28px;
            width: 90%;
            max-width: 440px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
            text-align: center;
            animation: modalFadeIn 0.25s ease-out;
        }

        .modal-details-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 24px;
            width: 92%;
            max-width: 620px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            animation: modalFadeIn 0.25s ease-out;
            max-height: 90vh;
            overflow-y: auto;
        }

        @keyframes modalFadeIn {
            from { opacity: 0; transform: scale(0.95); }
            to { opacity: 1; transform: scale(1); }
        }

        .modal-icon-circle {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: #fef2f2;
            color: #ef4444;
            font-size: 26px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 16px auto;
        }

        .modal-content-card h3 {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .modal-content-card p {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 22px;
            line-height: 1.5;
        }

        .modal-actions-row {
            display: flex;
            gap: 12px;
            justify-content: center;
        }

        .btn-modal-cancel {
            flex: 1;
            padding: 10px 16px;
            border-radius: 8px;
            border: 1px solid var(--border);
            background: #ffffff;
            color: #475569;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
        }

        .btn-modal-confirm-delete {
            flex: 1;
            padding: 10px 16px;
            border-radius: 8px;
            border: none;
            background: #ef4444;
            color: #ffffff;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-modal-confirm-delete:hover {
            background: #dc2626;
        }

        /* View Modal Inner Grid */
        .details-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #f1f5f9;
            padding-bottom: 12px;
            margin-bottom: 16px;
        }

        .details-header h3 {
            font-size: 17px;
            font-weight: 800;
            color: #0f172a;
        }

        .btn-close-x {
            background: none;
            border: none;
            font-size: 18px;
            color: #94a3b8;
            cursor: pointer;
        }

        .details-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
            margin-bottom: 14px;
            text-align: left;
        }

        .details-item label {
            display: block;
            font-size: 11px;
            font-weight: 700;
            color: #94a3b8;
            text-transform: uppercase;
            margin-bottom: 3px;
        }

        .details-item span {
            font-size: 13px;
            color: #1e293b;
            font-weight: 600;
        }

        .details-full {
            grid-column: 1 / -1;
        }

        .details-img-preview {
            width: 100%;
            height: 180px;
            border-radius: 12px;
            object-fit: cover;
            margin-bottom: 16px;
            border: 1px solid var(--border);
        }

        .empty-rooms-box {
            padding: 60px 20px;
            text-align: center;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="manage-rooms-container">
        
        <div class="page-header-row">
            <div class="header-title-meta">
                <h1>Manage Rooms</h1>
                <p>View, approve or remove rooms listed on the platform.</p>
            </div>

            <div class="header-controls">
                <div class="search-box">
                    <asp:TextBox ID="txtSearchRooms" runat="server" onkeyup="filterRoomsTableLive()" placeholder="Search rooms by name, owner or location..."></asp:TextBox>
                    <span class="search-btn-icon"><i class="fa-solid fa-magnifying-glass"></i></span>
                </div>

                <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="filter-dropdown" AutoPostBack="true" OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged">
                    <asp:ListItem Text="All Status" Value="All"></asp:ListItem>
                    <asp:ListItem Text="Approved" Value="Approved"></asp:ListItem>
                    <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                    <asp:ListItem Text="Rejected" Value="Rejected"></asp:ListItem>
                </asp:DropDownList>
            </div>
        </div>

        <asp:Panel ID="pnlStatusMsg" runat="server" Visible="false" CssClass="alert-box alert-success">
            <asp:Label ID="lblStatusMsg" runat="server"></asp:Label>
        </asp:Panel>

        <div class="table-card">
            <div id="noMatchBox" class="empty-rooms-box" style="display: none;">
                <i class="fa-solid fa-house-chimney-crack" style="font-size: 42px; color: #94a3b8; margin-bottom: 12px;"></i>
                <h3 style="font-size: 16px; color: #1e293b; margin-bottom: 6px;">No rooms found</h3>
                <p style="font-size: 13px; color: #64748b;">No rooms matched your live search term.</p>
            </div>

            <asp:Panel ID="pnlNoRooms" runat="server" Visible="false" CssClass="empty-rooms-box">
                <i class="fa-solid fa-house-chimney-crack" style="font-size: 42px; color: #94a3b8; margin-bottom: 12px;"></i>
                <h3 style="font-size: 16px; color: #1e293b; margin-bottom: 6px;">No rooms in database</h3>
                <p style="font-size: 13px; color: #64748b;">There are currently no rooms listed.</p>
            </asp:Panel>

            <asp:Repeater ID="rptAdminRooms" runat="server" OnItemCommand="rptAdminRooms_ItemCommand">
                <HeaderTemplate>
                    <table class="rooms-table" id="tblRoomsTable">
                        <thead>
                            <tr>
                                <th style="width: 50px;">#</th>
                                <th>Room Details</th>
                                <th>Owner</th>
                                <th>Location</th>
                                <th>Rent / Month</th>
                                <th>Status</th>
                                <th>Listed On</th>
                                <th style="min-width: 230px;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr class="room-row">
                        <td class="row-index"><%# Container.ItemIndex + 1 %></td>
                        <td>
                            <div class="room-meta-cell">
                                <%# GetRoomThumbnailHtml(Eval("ImageUrl"), Eval("Title")) %>
                                <div class="room-text-info">
                                    <h4 class="search-col"><%# Eval("Title") %></h4>
                                    <p><%# Eval("RoomSpecs") %></p>
                                </div>
                            </div>
                        </td>
                        <td class="search-col"><%# Eval("OwnerName") %></td>
                        <td class="search-col"><%# Eval("Location") %></td>
                        <td>
                            <span class="rent-amount">&#8377;<%# Eval("PricePerNight", "{0:N0}") %></span>
                        </td>
                        <td>
                            <span class='<%# "status-pill " + GetStatusClass(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </td>
                        <td><%# Eval("CreatedAt", "{0:dd MMM yyyy}") %></td>
                        <td>
                            <div class="actions-cell">
                                <!-- View Button (Opens Modal without redirecting) -->
                                <button type="button" class="btn-table-action btn-action-view" 
                                    onclick='openViewRoomModal("<%# Eval("RoomId") %>", "<%# Eval("Title") %>", "<%# Eval("OwnerName") %>", "<%# Eval("PricePerNight", "{0:N0}") %>", "<%# Eval("SecurityDeposit", "{0:N0}") %>", "<%# Eval("RoomType") %>", "<%# Eval("Floor") %>", "<%# Eval("City") %>", "<%# Eval("Pincode") %>", "<%# Eval("Address") %>", "<%# Eval("Status") %>", "<%# Eval("ImageUrl") %>")'>
                                    <i class="fa-regular fa-eye"></i> View
                                </button>

                                <!-- Approve Button -->
                                <asp:LinkButton ID="btnApprove" runat="server" 
                                    CssClass="btn-table-action btn-action-approve"
                                    CommandName="ApproveRoom" 
                                    CommandArgument='<%# Eval("RoomId") %>'
                                    Visible='<%# Eval("Status").ToString().ToLower() != "approved" %>'>
                                    <i class="fa-solid fa-check"></i> Approve
                                </asp:LinkButton>

                                <!-- Reject Button -->
                                <asp:LinkButton ID="btnReject" runat="server" 
                                    CssClass="btn-table-action btn-action-reject"
                                    CommandName="RejectRoom" 
                                    CommandArgument='<%# Eval("RoomId") %>'
                                    Visible='<%# Eval("Status").ToString().ToLower() != "rejected" %>'>
                                    <i class="fa-solid fa-xmark"></i> Reject
                                </asp:LinkButton>

                                <!-- Remove Button -->
                                <button type="button" class="btn-table-action btn-action-remove" 
                                    onclick='openRemoveModal("<%# Eval("RoomId") %>", "<%# Eval("Title") %>")'>
                                    <i class="fa-regular fa-trash-can"></i> Remove
                                </button>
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

    <input type="hidden" id="hfRoomIdToDelete" name="hfRoomIdToDelete" value="0" />

    <!-- 1. Room Details Modal Dialog -->
    <div id="viewRoomModal" class="modal-backdrop">
        <div class="modal-details-card">
            <div class="details-header">
                <h3 id="mdlTitle">Room Details</h3>
                <button type="button" class="btn-close-x" onclick="closeViewRoomModal()">&times;</button>
            </div>

            <img id="mdlImage" src="" alt="Room Image" class="details-img-preview" />

            <div class="details-grid">
                <div class="details-item">
                    <label>Owner Name</label>
                    <span id="mdlOwner"></span>
                </div>
                <div class="details-item">
                    <label>Status</label>
                    <span id="mdlStatus"></span>
                </div>
                <div class="details-item">
                    <label>Rent / Month</label>
                    <span id="mdlRent" style="color: #16a34a; font-weight: 800;"></span>
                </div>
                <div class="details-item">
                    <label>Security Deposit</label>
                    <span id="mdlDeposit"></span>
                </div>
                <div class="details-item">
                    <label>Room Type</label>
                    <span id="mdlType"></span>
                </div>
                <div class="details-item">
                    <label>Floor</label>
                    <span id="mdlFloor"></span>
                </div>
                <div class="details-item">
                    <label>City & Pincode</label>
                    <span id="mdlCityPin"></span>
                </div>
                <div class="details-item details-full">
                    <label>Full Address</label>
                    <span id="mdlAddress"></span>
                </div>
            </div>

            <div style="text-align: right; margin-top: 18px;">
                <button type="button" class="btn-modal-cancel" style="padding: 9px 24px;" onclick="closeViewRoomModal()">Close</button>
            </div>
        </div>
    </div>

    <!-- 2. Remove Room Confirmation Modal Dialog -->
    <div id="removeModal" class="modal-backdrop">
        <div class="modal-content-card">
            <div class="modal-icon-circle">
                <i class="fa-solid fa-triangle-exclamation"></i>
            </div>
            <h3>Remove Room</h3>
            <p>Are you sure you want to remove <strong id="modalRoomTitleText" style="color: #0f172a;">this room</strong> from the platform? This cannot be undone.</p>

            <div class="modal-actions-row">
                <button type="button" class="btn-modal-cancel" onclick="closeRemoveModal()">Cancel</button>
                <asp:Button ID="btnConfirmRemove" runat="server" Text="Yes, Remove" CssClass="btn-modal-confirm-delete" OnClick="btnConfirmRemove_Click" />
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function filterRoomsTableLive() {
            var input = document.getElementById('<%= txtSearchRooms.ClientID %>');
            var filter = input.value.toLowerCase().trim();
            var table = document.getElementById("tblRoomsTable");
            if (!table) return;

            var rows = table.getElementsByClassName("room-row");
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

        // Open View Details Modal
        function openViewRoomModal(roomId, title, owner, rent, deposit, type, floor, city, pin, address, status, imgUrl) {
            document.getElementById('mdlTitle').innerText = title + " (ID: #" + roomId + ")";
            document.getElementById('mdlOwner').innerText = owner;
            document.getElementById('mdlStatus').innerText = status;
            document.getElementById('mdlRent').innerText = "₹" + rent;
            document.getElementById('mdlDeposit').innerText = deposit ? "₹" + deposit : "N/A";
            document.getElementById('mdlType').innerText = type ? type : "Standard";
            document.getElementById('mdlFloor').innerText = floor ? floor : "1st Floor";
            document.getElementById('mdlCityPin').innerText = city + (pin ? " - " + pin : "");
            document.getElementById('mdlAddress').innerText = address;

            var imgElem = document.getElementById('mdlImage');
            if (imgUrl && imgUrl.trim() !== "") {
                imgElem.src = imgUrl;
                imgElem.style.display = "block";
            } else {
                imgElem.style.display = "none";
            }

            document.getElementById('viewRoomModal').style.display = 'flex';
        }

        function closeViewRoomModal() {
            document.getElementById('viewRoomModal').style.display = 'none';
        }

        function openRemoveModal(roomId, roomTitle) {
            document.getElementById('hfRoomIdToDelete').value = roomId;
            document.getElementById('modalRoomTitleText').innerText = '"' + roomTitle + '"';
            document.getElementById('removeModal').style.display = 'flex';
        }

        function closeRemoveModal() {
            document.getElementById('removeModal').style.display = 'none';
        }

        window.onclick = function (event) {
            var removeModal = document.getElementById('removeModal');
            var viewModal = document.getElementById('viewRoomModal');
            if (event.target == removeModal) {
                closeRemoveModal();
            }
            if (event.target == viewModal) {
                closeViewRoomModal();
            }
        };
    </script>
</asp:Content>
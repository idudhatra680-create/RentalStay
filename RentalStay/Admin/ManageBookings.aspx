<%@ Page Title="Manage Bookings" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ManageBookings.aspx.cs" Inherits="RentalStay.Admin.ManageBookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .manage-bookings-container {
            width: 100%;
            max-width: 100%;
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        .page-header-row {
            margin-bottom: 24px;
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

        /* Filter Tabs and Search Bar Row */
        .controls-toolbar-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            margin-bottom: 24px;
            flex-wrap: wrap;
        }

        .status-tabs-list {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .tab-filter-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 18px;
            border-radius: 20px;
            border: 1px solid var(--border);
            background: #ffffff;
            font-size: 13px;
            font-weight: 600;
            color: #475569;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s;
        }

        .tab-filter-btn:hover {
            border-color: #cbd5e1;
            background: #f8fafc;
        }

        .tab-filter-btn.active {
            background-color: #eafaf1;
            color: #196f3d;
            border-color: #a7f3d0;
            font-weight: 700;
        }

        .tab-count-badge {
            padding: 2px 7px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 700;
            background: #f1f5f9;
            color: #64748b;
        }

        .tab-filter-btn.active .tab-count-badge {
            background: #196f3d;
            color: #ffffff;
        }

        .search-filter-group {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .search-box-input {
            position: relative;
            width: 280px;
        }

        .search-box-input input {
            width: 100%;
            padding: 10px 38px 10px 36px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            color: #1e293b;
            outline: none;
            background: #ffffff;
            box-sizing: border-box;
            transition: border-color 0.2s;
        }

        .search-box-input input:focus {
            border-color: var(--primary);
        }

        .search-icon-left {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 13px;
        }

        .filter-select-btn {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 10px 16px;
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            color: #475569;
            outline: none;
            cursor: pointer;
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

        .bookings-table {
            width: 100%;
            min-width: 980px;
            border-collapse: collapse;
            text-align: left;
        }

        .bookings-table th {
            background: #f8fafc;
            padding: 16px 20px;
            font-size: 11px;
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px solid var(--border);
            white-space: nowrap;
        }

        .bookings-table td {
            padding: 18px 20px;
            font-size: 13px;
            color: #334155;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            white-space: nowrap;
        }

        .bookings-table tr:last-child td {
            border-bottom: none;
        }

        .bookings-table tr:hover {
            background-color: #fafbfc;
        }

        .booking-id-text {
            font-size: 13px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 3px;
        }

        .sub-meta-text {
            font-size: 11px;
            color: #94a3b8;
        }

        .tenant-cell-flex {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .tenant-avatar-circle {
            width: 38px;
            height: 38px;
            min-width: 38px;
            border-radius: 50%;
            object-fit: cover;
            border: 1px solid var(--border);
        }

        .tenant-avatar-initial {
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

        .tenant-name-text {
            font-size: 13px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 2px;
        }

        .room-title-text {
            font-size: 13px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 2px;
        }

        .period-box {
            display: flex;
            align-items: flex-start;
            gap: 8px;
            font-size: 12px;
            color: #475569;
        }

        .period-box i {
            color: #94a3b8;
            margin-top: 3px;
            font-size: 13px;
        }

        .period-dates {
            line-height: 1.4;
        }

        .rent-value {
            font-size: 14px;
            font-weight: 800;
            color: #16a34a;
        }

        .rent-value small {
            font-size: 11px;
            color: #94a3b8;
            font-weight: 500;
        }

        .status-pill {
            display: inline-block;
            padding: 4px 14px;
            border-radius: 14px;
            font-size: 11px;
            font-weight: 700;
            text-align: center;
            min-width: 82px;
        }

        .status-upcoming {
            background-color: #eff6ff;
            color: #2563eb;
        }

        .status-ongoing {
            background-color: #fff7ed;
            color: #ea580c;
        }

        .status-completed {
            background-color: #dcfce7;
            color: #15803d;
        }

        .status-cancelled {
            background-color: #fee2e2;
            color: #dc2626;
        }

        .btn-view-details {
            display: inline-flex;
            align-items: center;
            padding: 7px 16px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 700;
            color: #16a34a;
            border: 1px solid #86efac;
            background: #ffffff;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-view-details:hover {
            background-color: #f0fdf4;
            border-color: #16a34a;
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

        .modal-details-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 26px;
            width: 92%;
            max-width: 600px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            animation: modalFadeIn 0.25s ease-out;
            max-height: 90vh;
            overflow-y: auto;
        }

        @keyframes modalFadeIn {
            from { opacity: 0; transform: scale(0.95); }
            to { opacity: 1; transform: scale(1); }
        }

        .details-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #f1f5f9;
            padding-bottom: 12px;
            margin-bottom: 16px;
        }

        .details-header h3 {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
        }

        .btn-close-x {
            background: none;
            border: none;
            font-size: 20px;
            color: #94a3b8;
            cursor: pointer;
        }

        .details-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            margin-bottom: 16px;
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

        .empty-bookings-box {
            padding: 60px 20px;
            text-align: center;
        }

        .empty-bookings-box i {
            font-size: 42px;
            color: #94a3b8;
            margin-bottom: 12px;
        }

        .empty-bookings-box h3 {
            font-size: 16px;
            color: #1e293b;
            margin-bottom: 6px;
        }

        .empty-bookings-box p {
            font-size: 13px;
            color: #64748b;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="manage-bookings-container">
        
        <!-- Header Row -->
        <div class="page-header-row">
            <div class="header-title-meta">
                <h1>Manage Bookings</h1>
                <p>View all rental requests and booking history.</p>
            </div>
        </div>

        <!-- Controls: Status Tabs & Search -->
        <div class="controls-toolbar-row">
            
            <!-- Filter Tabs -->
            <div class="status-tabs-list">
                <a href='<%= ResolveUrl("~/Admin/ManageBookings.aspx?status=All") %>' class='<%= GetTabClass("All") %>'>
                    All Bookings <span class="tab-count-badge"><%= CountAll %></span>
                </a>

                <a href='<%= ResolveUrl("~/Admin/ManageBookings.aspx?status=Upcoming") %>' class='<%= GetTabClass("Upcoming") %>'>
                    Upcoming <span class="tab-count-badge"><%= CountUpcoming %></span>
                </a>

                <a href='<%= ResolveUrl("~/Admin/ManageBookings.aspx?status=Ongoing") %>' class='<%= GetTabClass("Ongoing") %>'>
                    Ongoing <span class="tab-count-badge"><%= CountOngoing %></span>
                </a>

                <a href='<%= ResolveUrl("~/Admin/ManageBookings.aspx?status=Completed") %>' class='<%= GetTabClass("Completed") %>'>
                    Completed <span class="tab-count-badge"><%= CountCompleted %></span>
                </a>

                <a href='<%= ResolveUrl("~/Admin/ManageBookings.aspx?status=Cancelled") %>' class='<%= GetTabClass("Cancelled") %>'>
                    Cancelled <span class="tab-count-badge"><%= CountCancelled %></span>
                </a>
            </div>

            <!-- Search & Filters -->
            <div class="search-filter-group">
                <div class="search-box-input">
                    <i class="fa-solid fa-magnifying-glass search-icon-left"></i>
                    <asp:TextBox ID="txtSearch" runat="server" onkeyup="filterBookingsTableLive()" placeholder="Search bookings..."></asp:TextBox>
                </div>

                <asp:DropDownList ID="ddlSortFilter" runat="server" CssClass="filter-select-btn" AutoPostBack="true" OnSelectedIndexChanged="ddlSortFilter_SelectedIndexChanged">
                    <asp:ListItem Text="Default Sorting" Value="Default"></asp:ListItem>
                    <asp:ListItem Text="Newest First" Value="Newest"></asp:ListItem>
                    <asp:ListItem Text="Oldest First" Value="Oldest"></asp:ListItem>
                    <asp:ListItem Text="Rent: High to Low" Value="RentHigh"></asp:ListItem>
                    <asp:ListItem Text="Rent: Low to High" Value="RentLow"></asp:ListItem>
                </asp:DropDownList>
            </div>

        </div>

        <!-- Bookings Table Card -->
        <div class="table-card">
            <div id="noMatchBox" class="empty-bookings-box" style="display: none;">
                <i class="fa-regular fa-calendar-xmark"></i>
                <h3>No bookings found</h3>
                <p>No booking records match your live search term.</p>
            </div>

            <asp:Panel ID="pnlNoBookings" runat="server" Visible="false" CssClass="empty-bookings-box">
                <i class="fa-regular fa-calendar-xmark"></i>
                <h3>No bookings in database</h3>
                <p>No booking records found for the selected filter.</p>
            </asp:Panel>

            <asp:Repeater ID="rptBookings" runat="server">
                <HeaderTemplate>
                    <table class="bookings-table" id="tblBookingsTable">
                        <thead>
                            <tr>
                                <th>Booking Details</th>
                                <th>Tenant Details</th>
                                <th>Room Details</th>
                                <th>Booking Period</th>
                                <th>Rent Amount</th>
                                <th>Status</th>
                                <th style="min-width: 140px;">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr class="booking-row">
                        <!-- Booking Details -->
                        <td>
                            <div class="booking-id-text search-col">#BK<%# Eval("BookingId") %></div>
                            <div class="sub-meta-text">Booked on: <%# Eval("CreatedAt", "{0:dd MMM yyyy}") %></div>
                        </td>

                        <!-- Tenant Details with Safe Photo / First-Letter Avatar -->
                        <td>
                            <div class="tenant-cell-flex">
                                <%# GetTenantAvatarHtml(Eval("TenantImage"), Eval("FullName")) %>
                                <div>
                                    <div class="tenant-name-text search-col"><%# Eval("FullName") %></div>
                                    <div class="sub-meta-text search-col"><%# Eval("Phone") %></div>
                                    <div class="sub-meta-text search-col"><%# Eval("Email") %></div>
                                </div>
                            </div>
                        </td>

                        <!-- Room Details -->
                        <td>
                            <div class="room-title-text search-col"><%# Eval("RoomTitle") %></div>
                            <div class="sub-meta-text search-col"><%# Eval("Address") %></div>
                        </td>

                        <!-- Booking Period -->
                        <td>
                            <div class="period-box">
                                <i class="fa-regular fa-calendar"></i>
                                <div class="period-dates">
                                    <%# Eval("StartDate", "{0:dd MMM yyyy}") %><br />
                                    to<br />
                                    <%# Eval("EndDate", "{0:dd MMM yyyy}") %>
                                </div>
                            </div>
                        </td>

                        <!-- Rent Amount -->
                        <td>
                            <div class="rent-value">
                                &#8377;<%# Eval("PricePerNight", "{0:N0}") %>
                                <br />
                                <small>/ month</small>
                            </div>
                        </td>

                        <!-- Status Badge -->
                        <td>
                            <span class='<%# "status-pill " + GetStatusBadgeClass(Eval("BookingStatus").ToString()) %>'>
                                <%# Eval("BookingStatus") %>
                            </span>
                        </td>

                        <!-- Action Button (Modal Popup) -->
                        <td>
                            <button type="button" class="btn-view-details" 
                                onclick='openBookingModal("<%# Eval("BookingId") %>", "<%# Eval("FullName") %>", "<%# Eval("Email") %>", "<%# Eval("Phone") %>", "<%# Eval("RoomTitle") %>", "<%# Eval("Address") %>", "<%# Eval("StartDate", "{0:dd MMM yyyy}") %>", "<%# Eval("EndDate", "{0:dd MMM yyyy}") %>", "<%# Eval("PricePerNight", "{0:N0}") %>", "<%# Eval("BookingStatus") %>", "<%# Eval("CreatedAt", "{0:dd MMM yyyy}") %>")'>
                                View Details
                            </button>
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

    <!-- Booking Details Modal Dialog -->
    <div id="bookingModal" class="modal-backdrop">
        <div class="modal-details-card">
            <div class="details-header">
                <h3 id="mdlBookingIdTitle">Booking Details</h3>
                <button type="button" class="btn-close-x" onclick="closeBookingModal()">&times;</button>
            </div>

            <div class="details-grid">
                <div class="details-item">
                    <label>Tenant Name</label>
                    <span id="mdlTenantName"></span>
                </div>
                <div class="details-item">
                    <label>Booking Status</label>
                    <span id="mdlBookingStatus"></span>
                </div>
                <div class="details-item">
                    <label>Tenant Phone</label>
                    <span id="mdlTenantPhone"></span>
                </div>
                <div class="details-item">
                    <label>Tenant Email</label>
                    <span id="mdlTenantEmail"></span>
                </div>
                <div class="details-item details-full">
                    <label>Room / Property Title</label>
                    <span id="mdlRoomTitle"></span>
                </div>
                <div class="details-item details-full">
                    <label>Property Address</label>
                    <span id="mdlRoomAddress"></span>
                </div>
                <div class="details-item">
                    <label>Move-In (Start) Date</label>
                    <span id="mdlStartDate"></span>
                </div>
                <div class="details-item">
                    <label>Move-Out (End) Date</label>
                    <span id="mdlEndDate"></span>
                </div>
                <div class="details-item">
                    <label>Monthly Rent</label>
                    <span id="mdlRent" style="color: #16a34a; font-weight: 800;"></span>
                </div>
                <div class="details-item">
                    <label>Booked On</label>
                    <span id="mdlBookedOn"></span>
                </div>
            </div>

            <div style="text-align: right; margin-top: 18px;">
                <button type="button" class="btn-view-details" style="padding: 9px 24px;" onclick="closeBookingModal()">Close</button>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function filterBookingsTableLive() {
            var input = document.getElementById('<%= txtSearch.ClientID %>');
            var filter = input.value.toLowerCase().trim();
            var table = document.getElementById("tblBookingsTable");
            if (!table) return;

            var rows = table.getElementsByClassName("booking-row");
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

        function openBookingModal(id, tenant, email, phone, room, address, start, end, rent, status, bookedOn) {
            document.getElementById('mdlBookingIdTitle').innerText = "Booking #BK" + id;
            document.getElementById('mdlTenantName').innerText = tenant;
            document.getElementById('mdlBookingStatus').innerText = status;
            document.getElementById('mdlTenantPhone').innerText = phone;
            document.getElementById('mdlTenantEmail').innerText = email;
            document.getElementById('mdlRoomTitle').innerText = room;
            document.getElementById('mdlRoomAddress').innerText = address;
            document.getElementById('mdlStartDate').innerText = start;
            document.getElementById('mdlEndDate').innerText = end;
            document.getElementById('mdlRent').innerText = "₹" + rent + " / month";
            document.getElementById('mdlBookedOn').innerText = bookedOn;

            document.getElementById('bookingModal').style.display = 'flex';
        }

        function closeBookingModal() {
            document.getElementById('bookingModal').style.display = 'none';
        }

        window.onclick = function (event) {
            var modal = document.getElementById('bookingModal');
            if (event.target == modal) {
                closeBookingModal();
            }
        };
    </script>
</asp:Content>
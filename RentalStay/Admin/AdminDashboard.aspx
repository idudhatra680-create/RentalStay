<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="RentalStay.Admin.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .admin-dashboard-container {
            width: 100%;
            max-width: 100%;
            margin: 0;
            padding: 0;
        }

        /* Top Header Row */
        .dashboard-header-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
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

        /* Date Range Filter Button */
        .date-range-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            color: #475569;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.04);
        }

        /* 4 KPI Cards Grid */
        .kpi-cards-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 28px;
        }

        .kpi-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 22px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .kpi-text-meta h6 {
            font-size: 11px;
            font-weight: 700;
            color: #94a3b8;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }

        .kpi-text-meta .kpi-number {
            font-size: 26px;
            font-weight: 800;
            color: #0f172a;
            line-height: 1;
        }

        .kpi-icon-pill {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .pill-blue { background: #eff6ff; color: #3b82f6; }
        .pill-green { background: #eafaf1; color: #10b981; }
        .pill-navy { background: #f0fdf4; color: #0284c7; }
        .pill-orange { background: #fff7ed; color: #f97316; }

        /* Tables 2-Column Section */
        .dashboard-tables-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
        }

        .panel-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-height: 380px;
        }

        .panel-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .panel-header h2 {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
        }

        .btn-view-all-link {
            font-size: 12px;
            font-weight: 600;
            color: #64748b;
            text-decoration: none;
            padding: 4px 10px;
            border: 1px solid var(--border);
            border-radius: 6px;
            background: #ffffff;
            transition: all 0.2s;
        }

        .btn-view-all-link:hover {
            border-color: var(--primary);
            color: var(--primary);
        }

        /* List Items */
        .items-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
            margin-bottom: 20px;
        }

        .list-item-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-bottom: 14px;
            border-bottom: 1px solid #f1f5f9;
        }

        .list-item-row:last-child {
            border-bottom: none;
            padding-bottom: 0;
        }

        .item-left {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .item-thumb {
            width: 52px;
            height: 44px;
            border-radius: 8px;
            object-fit: cover;
            border: 1px solid var(--border);
        }

        .item-details h4 {
            font-size: 13px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 2px;
        }

        .item-details h4 a {
            text-decoration: none;
            color: #0f172a;
        }

        .item-details h4 a:hover {
            color: var(--primary);
        }

        .item-details p {
            font-size: 11px;
            color: #64748b;
        }

        .item-right {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        /* Status Badges */
        .status-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 700;
            min-width: 82px;
            text-align: center;
        }

        .badge-confirmed, .badge-approved {
            background-color: #dcfce7;
            color: #166534;
        }

        .badge-pending {
            background-color: #fff7ed;
            color: #ea580c;
        }

        .badge-cancelled, .badge-rejected {
            background-color: #fee2e2;
            color: #991b1b;
        }

        .item-date {
            font-size: 11px;
            color: #94a3b8;
            min-width: 75px;
            text-align: right;
        }

        /* Bottom Footer Link */
        .panel-footer-link {
            display: block;
            text-align: center;
            padding-top: 14px;
            border-top: 1px solid #f1f5f9;
            font-size: 13px;
            font-weight: 700;
            color: #2563eb;
            text-decoration: none;
            transition: color 0.2s;
        }

        .panel-footer-link:hover {
            color: #1d4ed8;
            text-decoration: underline;
        }

        .empty-dash-box {
            padding: 30px 10px;
            text-align: center;
            color: #94a3b8;
            font-size: 13px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="admin-dashboard-container">
        
        <!-- Header Row -->
        <div class="dashboard-header-row">
            <div class="header-title-meta">
                <h1>Admin Dashboard</h1>
                <p>Welcome back! Here's an overview of your system.</p>
            </div>

            <!-- Dynamic Date Range Selector -->
            <div class="date-range-badge">
                <i class="fa-regular fa-calendar"></i>
                <asp:Label ID="lblDateRange" runat="server"></asp:Label>
            </div>
        </div>

        <!-- 4 Top KPI Cards -->
        <div class="kpi-cards-grid">
            <div class="kpi-card">
                <div class="kpi-text-meta">
                    <h6>Total Users</h6>
                    <div class="kpi-number"><asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label></div>
                </div>
                <div class="kpi-icon-pill pill-blue"><i class="fa-solid fa-users"></i></div>
            </div>

            <div class="kpi-card">
                <div class="kpi-text-meta">
                    <h6>Total Owners</h6>
                    <div class="kpi-number"><asp:Label ID="lblTotalOwners" runat="server" Text="0"></asp:Label></div>
                </div>
                <div class="kpi-icon-pill pill-green"><i class="fa-solid fa-user-tie"></i></div>
            </div>

            <div class="kpi-card">
                <div class="kpi-text-meta">
                    <h6>Total Rooms</h6>
                    <div class="kpi-number"><asp:Label ID="lblTotalRooms" runat="server" Text="0"></asp:Label></div>
                </div>
                <div class="kpi-icon-pill pill-navy"><i class="fa-solid fa-city"></i></div>
            </div>

            <div class="kpi-card">
                <div class="kpi-text-meta">
                    <h6>Total Bookings</h6>
                    <div class="kpi-number"><asp:Label ID="lblTotalBookings" runat="server" Text="0"></asp:Label></div>
                </div>
                <div class="kpi-icon-pill pill-orange"><i class="fa-regular fa-calendar-check"></i></div>
            </div>
        </div>

        <!-- Recent Bookings & Room Requests Comparison Grid -->
        <div class="dashboard-tables-grid">
            
            <!-- Left: Recent Bookings -->
            <div class="panel-card">
                <div>
                    <div class="panel-header">
                        <h2>Recent Bookings</h2>
                        <a href='<%= ResolveUrl("~/Admin/ManageBookings.aspx") %>' class="btn-view-all-link">View all</a>
                    </div>

                    <div class="items-list">
                        <asp:Panel ID="pnlNoBookings" runat="server" Visible="false" CssClass="empty-dash-box">
                            No recent bookings found.
                        </asp:Panel>

                        <asp:Repeater ID="rptRecentBookings" runat="server">
                            <ItemTemplate>
                                <div class="list-item-row">
                                    <div class="item-left">
                                        <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Title") %>' class="item-thumb" />
                                        <div class="item-details">
                                            <h4>
                                                <a href='<%# ResolveUrl("~/Owner/OwnerRoomDetails.aspx?id=" + Eval("RoomId")) %>'>
                                                    <%# Eval("Title") %>
                                                </a>
                                            </h4>
                                            <p>Booked by <%# Eval("TenantName") %></p>
                                        </div>
                                    </div>
                                    <div class="item-right">
                                        <span class='<%# "status-badge " + GetBookingStatusBadgeClass(Eval("BookingStatus").ToString()) %>'>
                                            <%# Eval("BookingStatus") %>
                                        </span>
                                        <div class="item-date"><%# Eval("CreatedAt", "{0:MMM dd, yyyy}") %></div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <a href='<%= ResolveUrl("~/Admin/ManageBookings.aspx") %>' class="panel-footer-link">
                    View All Bookings &rarr;
                </a>
            </div>

            <!-- Right: Recent Room Requests -->
            <div class="panel-card">
                <div>
                    <div class="panel-header">
                        <h2>Recent Room Requests</h2>
                        <a href='<%= ResolveUrl("~/Admin/RoomVerification.aspx") %>' class="btn-view-all-link">View all</a>
                    </div>

                    <div class="items-list">
                        <asp:Panel ID="pnlNoRequests" runat="server" Visible="false" CssClass="empty-dash-box">
                            No pending room verification requests.
                        </asp:Panel>

                        <asp:Repeater ID="rptRecentRoomRequests" runat="server">
                            <ItemTemplate>
                                <div class="list-item-row">
                                    <div class="item-left">
                                        <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Title") %>' class="item-thumb" />
                                        <div class="item-details">
                                            <h4>
                                                <a href='<%# ResolveUrl("~/Owner/OwnerRoomDetails.aspx?id=" + Eval("RoomId")) %>'>
                                                    <%# Eval("Title") %>
                                                </a>
                                            </h4>
                                            <p>Requested by <%# Eval("OwnerName") %></p>
                                        </div>
                                    </div>
                                    <div class="item-right">
                                        <span class='<%# "status-badge " + GetRoomStatusBadgeClass(Eval("Status").ToString()) %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                        <div class="item-date"><%# Eval("CreatedAt", "{0:MMM dd, yyyy}") %></div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

                <a href='<%= ResolveUrl("~/Admin/RoomVerification.aspx") %>' class="panel-footer-link">
                    View All Requests &rarr;
                </a>
            </div>

        </div>

    </div>
</asp:Content>
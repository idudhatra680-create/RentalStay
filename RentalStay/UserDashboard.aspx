<%@ Page Title="User Dashboard" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="UserDashboard.aspx.cs" Inherits="RentalStay.UserDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .dash-container {
            max-width: 1200px;
            margin: 36px auto 60px auto;
            padding: 0 20px;
        }

        /* Hero Welcome Banner */
        .welcome-banner {
            background: linear-gradient(135deg, #196f3d 0%, #145a32 100%);
            border-radius: 20px;
            padding: 36px 40px;
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 24px;
            margin-bottom: 32px;
            box-shadow: 0 10px 25px rgba(25, 111, 61, 0.15);
        }

        .welcome-text h1 {
            font-size: 26px;
            font-weight: 800;
            margin-bottom: 8px;
        }

        .welcome-text p {
            font-size: 14px;
            color: #d1fae5;
            max-width: 540px;
            line-height: 1.5;
        }

        .btn-browse-hero {
            background: #ffffff;
            color: #196f3d;
            text-decoration: none;
            font-size: 14px;
            font-weight: 700;
            padding: 12px 24px;
            border-radius: 10px;
            white-space: nowrap;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .btn-browse-hero:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.12);
        }

        /* Stats Cards Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-bottom: 36px;
        }

        .stat-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 16px;
            padding: 22px 24px;
            display: flex;
            align-items: center;
            gap: 16px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .stat-icon {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .icon-green { background: #eafaf1; color: #196f3d; }
        .icon-amber { background: #fef3c7; color: #d97706; }
        .icon-blue { background: #e0f2fe; color: #0284c7; }
        .icon-red { background: #fee2e2; color: #dc2626; }

        .stat-info h3 {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            line-height: 1.1;
            margin-bottom: 4px;
        }

        .stat-info p {
            font-size: 13px;
            font-weight: 600;
            color: #64748b;
        }

        /* Section Header */
        .section-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 18px;
        }

        .section-header h2 {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
        }

        .view-all-link {
            font-size: 13px;
            font-weight: 700;
            color: #196f3d;
            text-decoration: none;
        }

        .view-all-link:hover {
            text-decoration: underline;
        }

        /* Recent Bookings Table Card */
        .table-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 16px;
            overflow: hidden;
            margin-bottom: 40px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .data-table {
            width: 100%;
            border-collapse: collapse;
        }

        .data-table th {
            background: #f8fafc;
            padding: 14px 20px;
            text-align: left;
            font-size: 12px;
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            border-bottom: 1px solid #e2e8f0;
        }

        .data-table td {
            padding: 16px 20px;
            font-size: 13px;
            color: #1e293b;
            border-bottom: 1px solid #f1f5f9;
        }

        .data-table tr:last-child td {
            border-bottom: none;
        }

        .badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            display: inline-block;
        }

        .badge-approved { background: #dcfce7; color: #166534; }
        .badge-pending { background: #fef3c7; color: #92400e; }
        .badge-rejected { background: #fee2e2; color: #991b1b; }

        /* Featured Rooms Grid */
        .rooms-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        .room-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.03);
            transition: transform 0.2s;
        }

        .room-card:hover {
            transform: translateY(-4px);
        }

        .room-img {
            width: 100%;
            height: 190px;
            object-fit: cover;
        }

        .room-body {
            padding: 18px 20px;
        }

        .room-title {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .room-loc {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 14px;
        }

        .room-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-top: 12px;
            border-top: 1px solid #f1f5f9;
        }

        .room-price {
            font-size: 16px;
            font-weight: 800;
            color: #196f3d;
        }

        .btn-details {
            background: #eafaf1;
            color: #196f3d;
            text-decoration: none;
            font-size: 12px;
            font-weight: 700;
            padding: 8px 14px;
            border-radius: 8px;
        }

        .btn-details:hover {
            background: #196f3d;
            color: #ffffff;
        }

        .empty-state {
            padding: 36px 20px;
            text-align: center;
            color: #64748b;
            font-size: 14px;
        }

        @media (max-width: 992px) {
            .stats-grid { grid-template-columns: repeat(2, 1fr); }
            .rooms-grid { grid-template-columns: repeat(2, 1fr); }
            .welcome-banner { flex-direction: column; align-items: flex-start; }
        }

        @media (max-width: 640px) {
            .stats-grid { grid-template-columns: 1fr; }
            .rooms-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="dash-container">
        <!-- Welcome Banner -->
        <div class="welcome-banner">
            <div class="welcome-text">
                <h1>Welcome back, <asp:Label ID="lblWelcomeName" runat="server" Text="User"></asp:Label>!</h1>
                <p>Track your active rental requests, manage confirmed bookings, and discover verified rooms tailored to your budget.</p>
            </div>
            <a href="RoomListing.aspx" class="btn-browse-hero">
                <i class="fa-solid fa-magnifying-glass" style="margin-right: 6px;"></i> Browse Rooms
            </a>
        </div>

        <!-- Dynamic Statistics Cards -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon icon-blue">
                    <i class="fa-solid fa-calendar-check"></i>
                </div>
                <div class="stat-info">
                    <h3><asp:Label ID="lblTotalBookings" runat="server" Text="0"></asp:Label></h3>
                    <p>Total Bookings</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon icon-green">
                    <i class="fa-solid fa-circle-check"></i>
                </div>
                <div class="stat-info">
                    <h3><asp:Label ID="lblApprovedBookings" runat="server" Text="0"></asp:Label></h3>
                    <p>Approved Stays</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon icon-amber">
                    <i class="fa-solid fa-clock"></i>
                </div>
                <div class="stat-info">
                    <h3><asp:Label ID="lblPendingBookings" runat="server" Text="0"></asp:Label></h3>
                    <p>Pending Requests</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon icon-red">
                    <i class="fa-solid fa-house-circle-check"></i>
                </div>
                <div class="stat-info">
                    <h3><asp:Label ID="lblAvailableRooms" runat="server" Text="0"></asp:Label></h3>
                    <p>Verified Rooms</p>
                </div>
            </div>
        </div>

        <!-- Recent Bookings Section -->
        <div class="section-header">
            <h2>Recent Booking Requests</h2>
            <a href="MyBookings.aspx" class="view-all-link">View All Bookings &rarr;</a>
        </div>

        <div class="table-card">
            <asp:Repeater ID="rptRecentBookings" runat="server">
                <HeaderTemplate>
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Room Title</th>
                                <th>Location</th>
                                <th>Check-In Date</th>
                                <th>Monthly Rent</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td style="font-weight: 700;"><%# Eval("Title") %></td>
                        <td><%# Eval("City") %></td>
                        <td><%# Eval("CheckInDate", "{0:dd MMM yyyy}") %></td>
                        <td style="font-weight: 700; color: #196f3d;">₹<%# Eval("RentAmount", "{0:N0}") %></td>
                        <td>
                            <span class='badge <%# GetStatusBadgeClass(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoBookings" runat="server" Visible="false" CssClass="empty-state">
                You have not made any booking requests yet. <a href="RoomListing.aspx" style="color: #196f3d; font-weight: 700;">Explore available rooms</a>.
            </asp:Panel>
        </div>

        <!-- Latest Verified Rooms Section -->
        <div class="section-header">
            <h2>Latest Verified Rooms</h2>
            <a href="RoomListing.aspx" class="view-all-link">Browse All Rooms &rarr;</a>
        </div>

        <div class="rooms-grid">
            <asp:Repeater ID="rptLatestRooms" runat="server">
                <ItemTemplate>
                    <div class="room-card">
                        <img src='<%# ResolveUrl(string.IsNullOrEmpty(Eval("ImageUrl")?.ToString()) ? "~/Images/default-room.jpg" : Eval("ImageUrl").ToString()) %>' class="room-img" alt="Room Image" />
                        <div class="room-body">
                            <div class="room-title"><%# Eval("Title") %></div>
                            <div class="room-loc">
                                <i class="fa-solid fa-location-dot" style="color: #196f3d; margin-right: 4px;"></i>
                                <%# Eval("City") %>
                            </div>
                            <div class="room-footer">
                                <div class="room-price">₹<%# Eval("RentAmount", "{0:N0}") %> <span style="font-size: 11px; font-weight: 500; color: #64748b;">/ mo</span></div>
                                <a href='RoomDetails.aspx?RoomId=<%# Eval("RoomId") %>' class="btn-details">View Details</a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
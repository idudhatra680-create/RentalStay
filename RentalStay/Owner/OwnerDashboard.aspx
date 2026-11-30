<%@ Page Title="Owner Dashboard" Language="C#" MasterPageFile="~/Owner/Owner.Master" AutoEventWireup="true" CodeBehind="OwnerDashboard.aspx.cs" Inherits="RentalStay.Owner.OwnerDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .page-title-box h1 {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .page-title-box p {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 24px;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(5, 1fr);
            gap: 16px;
            margin-bottom: 28px;
        }

        .stat-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 18px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.02);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .stat-top {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 12px;
        }

        .stat-icon {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
        }

        .icon-green { background: #eafaf1; color: #196f3d; }
        .icon-blue { background: #eff6ff; color: #2563eb; }
        .icon-orange { background: #fff7ed; color: #ea580c; }
        .icon-approved { background: #f0fdf4; color: #16a34a; }
        .icon-rejected { background: #fef2f2; color: #dc2626; }

        .stat-label {
            font-size: 11px;
            font-weight: 600;
            color: #64748b;
            line-height: 1.2;
        }

        .stat-val {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            margin-left: 50px;
            margin-bottom: 12px;
        }

        .stat-link {
            font-size: 11px;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        .link-green { color: #196f3d; }
        .link-blue { color: #2563eb; }
        .link-orange { color: #ea580c; }
        .link-approved { color: #16a34a; }
        .link-rejected { color: #dc2626; }

        .dashboard-grid {
            display: grid;
            grid-template-columns: 1.2fr 1fr;
            gap: 24px;
            margin-bottom: 28px;
        }

        .panel-box {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 22px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.02);
        }

        .panel-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 18px;
        }

        .panel-header h3 {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
        }

        .btn-view-all {
            background: #ffffff;
            border: 1px solid var(--border);
            padding: 5px 12px;
            border-radius: 8px;
            font-size: 12px;
            color: #475569;
            text-decoration: none;
            font-weight: 600;
        }

        .request-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #f8fafc;
        }

        .request-item:last-child {
            border-bottom: none;
        }

        .user-meta-group {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .user-thumb {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            object-fit: cover;
        }

        .user-meta h4 {
            font-size: 13px;
            font-weight: 700;
            color: #1e293b;
        }

        .user-meta p {
            font-size: 11px;
            color: #94a3b8;
        }

        .date-meta {
            font-size: 11px;
            color: #64748b;
        }

        .date-meta b {
            color: #1e293b;
            display: block;
        }

        .status-badge {
            padding: 4px 10px;
            border-radius: 20px;
            font-size: 10px;
            font-weight: 700;
        }

        .badge-pending { background: #fff7ed; color: #ea580c; }
        .badge-approved { background: #f0fdf4; color: #16a34a; }
        .badge-rejected { background: #fef2f2; color: #dc2626; }

        .btn-action-arrow {
            color: #cbd5e1;
            font-size: 12px;
            text-decoration: none;
        }

        .room-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #f8fafc;
        }

        .room-item:last-child {
            border-bottom: none;
        }

        .room-meta-group {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .room-thumb {
            width: 55px;
            height: 42px;
            border-radius: 8px;
            object-fit: cover;
        }

        .room-meta h4 {
            font-size: 13px;
            font-weight: 700;
            color: #1e293b;
        }

        .room-meta p {
            font-size: 11px;
            color: #64748b;
        }

        .badge-occupied { background: #eff6ff; color: #2563eb; }
        .badge-available { background: #eafaf1; color: #196f3d; }

        .quick-actions-title {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 14px;
        }

        .quick-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 18px;
        }

        .quick-action-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 14px;
            padding: 16px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            text-decoration: none;
            color: inherit;
            box-shadow: 0 2px 8px rgba(0,0,0,0.02);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .quick-action-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 14px rgba(0,0,0,0.06);
        }

        .quick-left {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .quick-icon {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 15px;
        }

        .quick-text h4 {
            font-size: 13px;
            font-weight: 700;
            color: #1e293b;
        }

        .quick-text p {
            font-size: 10px;
            color: #94a3b8;
        }

        .msg-count-pill {
            background: #196f3d;
            color: #ffffff;
            font-size: 10px;
            font-weight: 700;
            padding: 2px 7px;
            border-radius: 10px;
        }

        .empty-panel-text {
            text-align: center;
            padding: 24px 10px;
            font-size: 13px;
            color: #94a3b8;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="page-title-box">
        <h1>Owner Dashboard</h1>
        <p>Here's an overview of your rooms and requests.</p>
    </div>

    <!-- 5 Stats Cards Row -->
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-top">
                <div class="stat-icon icon-green"><i class="fa-solid fa-house"></i></div>
                <div class="stat-label">Total<br />Rooms</div>
            </div>
            <div class="stat-val"><asp:Label ID="lblTotalRooms" runat="server" Text="0"></asp:Label></div>
            <a href='<%= ResolveUrl("~/Owner/MyRooms.aspx") %>' class="stat-link link-green">View all rooms &rarr;</a>
        </div>

        <div class="stat-card">
            <div class="stat-top">
                <div class="stat-icon icon-blue"><i class="fa-regular fa-file-lines"></i></div>
                <div class="stat-label">Total<br />Requests</div>
            </div>
            <div class="stat-val"><asp:Label ID="lblTotalRequests" runat="server" Text="0"></asp:Label></div>
            <a href='<%= ResolveUrl("~/Owner/RentalRequests.aspx") %>' class="stat-link link-blue">View all requests &rarr;</a>
        </div>

        <div class="stat-card">
            <div class="stat-top">
                <div class="stat-icon icon-orange"><i class="fa-regular fa-clock"></i></div>
                <div class="stat-label">Pending<br />Requests</div>
            </div>
            <div class="stat-val"><asp:Label ID="lblPendingRequests" runat="server" Text="0"></asp:Label></div>
            <a href='<%= ResolveUrl("~/Owner/RentalRequests.aspx?status=Pending") %>' class="stat-link link-orange">View pending &rarr;</a>
        </div>

        <div class="stat-card">
            <div class="stat-top">
                <div class="stat-icon icon-approved"><i class="fa-regular fa-circle-check"></i></div>
                <div class="stat-label">Approved<br />Requests</div>
            </div>
            <div class="stat-val"><asp:Label ID="lblApprovedRequests" runat="server" Text="0"></asp:Label></div>
            <a href='<%= ResolveUrl("~/Owner/RentalRequests.aspx?status=Approved") %>' class="stat-link link-approved">View approved &rarr;</a>
        </div>

        <div class="stat-card">
            <div class="stat-top">
                <div class="stat-icon icon-rejected"><i class="fa-regular fa-circle-xmark"></i></div>
                <div class="stat-label">Rejected<br />Requests</div>
            </div>
            <div class="stat-val"><asp:Label ID="lblRejectedRequests" runat="server" Text="0"></asp:Label></div>
            <a href='<%= ResolveUrl("~/Owner/RentalRequests.aspx?status=Rejected") %>' class="stat-link link-rejected">View rejected &rarr;</a>
        </div>
    </div>

    <!-- Middle 2 Column Section -->
    <div class="dashboard-grid">
        
        <!-- Left: Recent Rental Requests -->
        <div class="panel-box">
            <div class="panel-header">
                <h3>Recent Rental Requests</h3>
                <a href='<%= ResolveUrl("~/Owner/RentalRequests.aspx") %>' class="btn-view-all">View all</a>
            </div>

            <asp:Repeater ID="rptRecentRequests" runat="server">
                <ItemTemplate>
                    <div class="request-item">
                        <div class="user-meta-group">
                            <img src='<%# ResolveUrl(string.IsNullOrEmpty(Eval("TenantImage")?.ToString()) ? "~/Images/default-user.png" : Eval("TenantImage").ToString()) %>'
                                 onerror="this.src='https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=80&q=80';"
                                 alt="Tenant" class="user-thumb" />
                            <div class="user-meta">
                                <h4><%# Eval("FullName") %></h4>
                                <p><%# Eval("RoomTitle") %></p>
                            </div>
                        </div>

                        <div class="date-meta">
                            <b><%# Eval("CreatedAt", "{0:dd MMM yyyy}") %></b>
                            Move-in: <%# Eval("MoveInDate", "{0:dd MMM yyyy}") %>
                        </div>

                        <div>
                            <span class='<%# "status-badge " + GetStatusClass(Eval("BookingStatus").ToString()) %>'>
                                <%# Eval("BookingStatus") %>
                            </span>
                        </div>

                        <a href='<%# ResolveUrl("~/Owner/RentalRequests.aspx") %>' class="btn-action-arrow">
                            <i class="fa-solid fa-chevron-right"></i>
                        </a>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoRequests" runat="server" Visible="false" CssClass="empty-panel-text">
                No rental requests received yet.
            </asp:Panel>
        </div>

        <!-- Right: My Rooms -->
        <div class="panel-box">
            <div class="panel-header">
                <h3>My Rooms</h3>
                <a href='<%= ResolveUrl("~/Owner/MyRooms.aspx") %>' class="btn-view-all">View all</a>
            </div>

            <asp:Repeater ID="rptOwnerRooms" runat="server">
                <ItemTemplate>
                    <div class="room-item">
                        <div class="room-meta-group">
                            <img src='<%# ResolveUrl(string.IsNullOrEmpty(Eval("ImageUrl")?.ToString()) ? "~/Images/default-room.jpg" : Eval("ImageUrl").ToString()) %>'
                                 onerror="this.src='https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=150&q=80';"
                                 alt="Room" class="room-thumb" />
                            <div class="room-meta">
                                <h4><%# Eval("Title") %></h4>
                                <p>&#8377;<%# Eval("PricePerNight", "{0:N0}") %> / month</p>
                            </div>
                        </div>

                        <div>
                            <span class='<%# "status-badge " + GetRoomStatusBadgeClass(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </div>

                        <a href='<%# ResolveUrl("~/Owner/EditRoom.aspx?id=" + Eval("RoomId")) %>' class="btn-action-arrow">
                            <i class="fa-solid fa-chevron-right"></i>
                        </a>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoRooms" runat="server" Visible="false" CssClass="empty-panel-text">
                You haven't listed any rooms yet.
            </asp:Panel>
        </div>

    </div>

    <!-- Quick Actions -->
    <div>
        <h3 class="quick-actions-title">Quick Actions</h3>
        <div class="quick-grid">
            <a href='<%= ResolveUrl("~/Owner/AddRoom.aspx") %>' class="quick-action-card">
                <div class="quick-left">
                    <div class="quick-icon" style="background:#196f3d; color:#ffffff;"><i class="fa-solid fa-plus"></i></div>
                    <div class="quick-text">
                        <h4>Add New Room</h4>
                        <p>List a new room</p>
                    </div>
                </div>
                <i class="fa-solid fa-chevron-right" style="font-size:12px; color:#cbd5e1;"></i>
            </a>

            <a href='<%= ResolveUrl("~/Owner/RentalRequests.aspx") %>' class="quick-action-card">
                <div class="quick-left">
                    <div class="quick-icon" style="background:#eff6ff; color:#2563eb;"><i class="fa-regular fa-file-lines"></i></div>
                    <div class="quick-text">
                        <h4>View Rental Requests</h4>
                        <p>Manage tenant requests</p>
                    </div>
                </div>
                <i class="fa-solid fa-chevron-right" style="font-size:12px; color:#cbd5e1;"></i>
            </a>

            <a href='<%= ResolveUrl("~/Owner/ManageBookings.aspx") %>' class="quick-action-card">
                <div class="quick-left">
                    <div class="quick-icon" style="background:#fff7ed; color:#ea580c;"><i class="fa-regular fa-calendar-check"></i></div>
                    <div class="quick-text">
                        <h4>Manage Bookings</h4>
                        <p>View all confirmed bookings</p>
                    </div>
                </div>
                <i class="fa-solid fa-chevron-right" style="font-size:12px; color:#cbd5e1;"></i>
            </a>

            <a href='<%= ResolveUrl("~/Owner/Messages.aspx") %>' class="quick-action-card">
                <div class="quick-left">
                    <div class="quick-icon" style="background:#f3e8ff; color:#9333ea;"><i class="fa-regular fa-comment-dots"></i></div>
                    <div class="quick-text">
                        <h4>Messages</h4>
                        <p>Check your messages</p>
                    </div>
                </div>
                <span class="msg-count-pill"><asp:Label ID="lblUnreadMsgCount" runat="server" Text="0"></asp:Label></span>
            </a>
        </div>
    </div>

</asp:Content>
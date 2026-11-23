<%@ Page Title="Manage Bookings" Language="C#" MasterPageFile="~/Owner/Owner.Master" AutoEventWireup="true" CodeBehind="ManageBookings.aspx.cs" Inherits="RentalStay.Owner.ManageBookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .bookings-container {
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

        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 18px;
            margin-bottom: 28px;
        }

        .stat-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 20px;
            display: flex;
            align-items: center;
            gap: 16px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .stat-icon {
            width: 46px;
            height: 46px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }

        .stat-green { background: #eafaf1; color: #196f3d; }
        .stat-blue { background: #eff6ff; color: #2563eb; }
        .stat-orange { background: #fff7ed; color: #ea580c; }
        .stat-purple { background: #f5f3ff; color: #7c3aed; }

        .stat-info h3 {
            font-size: 22px;
            font-weight: 800;
            color: #0f172a;
            line-height: 1.1;
        }

        .stat-info p {
            font-size: 12px;
            color: #64748b;
            font-weight: 600;
            margin-top: 4px;
        }

        /* Filter & Search Bar */
        .filter-bar-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 18px 24px;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 16px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .search-box {
            position: relative;
            flex: 1;
            max-width: 420px;
        }

        .search-box i {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 13px;
        }

        .search-input {
            width: 100%;
            padding: 9px 14px 9px 38px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            color: #1e293b;
            outline: none;
            transition: border-color 0.2s;
        }

        .search-input:focus {
            border-color: var(--primary);
        }

        .filter-controls {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .select-filter {
            padding: 9px 14px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            color: #475569;
            background: #ffffff;
            outline: none;
            cursor: pointer;
        }

        .select-filter:focus {
            border-color: var(--primary);
        }

        .btn-filter-apply {
            padding: 9px 20px;
            background: var(--primary);
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-filter-apply:hover {
            background: var(--primary-dark);
        }

        /* Bookings Table Card */
        .table-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            margin-bottom: 40px;
        }

        .bookings-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        .bookings-table th {
            background: #f8fafc;
            padding: 16px 20px;
            font-size: 12px;
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px solid var(--border);
        }

        .bookings-table td {
            padding: 16px 20px;
            font-size: 13px;
            color: #334155;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
        }

        .bookings-table tr:last-child td {
            border-bottom: none;
        }

        .bookings-table tr:hover {
            background-color: #fafbfc;
        }

        /* Tenant Details Cell */
        .tenant-cell {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .tenant-thumb {
            width: 38px;
            height: 38px;
            border-radius: 50%;
            object-fit: cover;
            border: 1px solid var(--border);
        }

        .tenant-name-meta h4 {
            font-size: 13px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 2px;
        }

        .tenant-name-meta p {
            font-size: 11px;
            color: #94a3b8;
        }

        /* Status Pills */
        .status-pill {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            text-align: center;
        }

        .status-active { background: #eafaf1; color: #196f3d; }
        .status-completed { background: #eff6ff; color: #2563eb; }
        .status-cancelled { background: #fef2f2; color: #dc2626; }

        /* Action Buttons */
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
            cursor: pointer;
            text-decoration: none;
            border: 1px solid var(--border);
            background: #ffffff;
            transition: all 0.2s;
        }

        .btn-action-view {
            color: #0284c7;
            background: #f0f9ff;
            border-color: #bae6fd;
        }

        .btn-action-view:hover {
            background: #e0f2fe;
            color: #0369a1;
        }

        .btn-action-end {
            color: #ef4444;
            border-color: #fecaca;
        }

        .btn-action-end:hover {
            background: #fef2f2;
        }

        /* Empty State */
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
    <div class="bookings-container">
        
        <!-- Header -->
        <div class="page-header-row">
            <h1>Manage Bookings</h1>
            <p>View, track, and manage all tenant bookings across your rooms.</p>
        </div>

        <!-- 4 Stats Cards -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon stat-green"><i class="fa-regular fa-calendar-check"></i></div>
                <div class="stat-info">
                    <h3><asp:Label ID="lblTotalBookings" runat="server" Text="0"></asp:Label></h3>
                    <p>Total Bookings</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon stat-blue"><i class="fa-solid fa-person-shelter"></i></div>
                <div class="stat-info">
                    <h3><asp:Label ID="lblActiveStays" runat="server" Text="0"></asp:Label></h3>
                    <p>Active Stays</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon stat-orange"><i class="fa-solid fa-clock-rotate-left"></i></div>
                <div class="stat-info">
                    <h3><asp:Label ID="lblCompletedStays" runat="server" Text="0"></asp:Label></h3>
                    <p>Completed Stays</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon stat-purple"><i class="fa-solid fa-indian-rupee-sign"></i></div>
                <div class="stat-info">
                    <h3>&#8377;<asp:Label ID="lblTotalRevenue" runat="server" Text="0"></asp:Label></h3>
                    <p>Total Revenue</p>
                </div>
            </div>
        </div>

        <!-- Filter & Search Controls -->
        <div class="filter-bar-card">
            <div class="search-box">
                <i class="fa-solid fa-magnifying-glass"></i>
                <asp:TextBox ID="txtSearch" runat="server" CssClass="search-input" placeholder="Search by tenant name, email, or room..."></asp:TextBox>
            </div>

            <div class="filter-controls">
                <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="select-filter">
                    <asp:ListItem Text="All Status" Value="All"></asp:ListItem>
                    <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                    <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>
                    <asp:ListItem Text="Cancelled" Value="Cancelled"></asp:ListItem>
                </asp:DropDownList>

                <asp:Button ID="btnFilter" runat="server" Text="Apply Filter" CssClass="btn-filter-apply" OnClick="btnFilter_Click" />
            </div>
        </div>

        <!-- Bookings Table -->
        <div class="table-card">
            <asp:Panel ID="pnlNoBookings" runat="server" Visible="false" CssClass="empty-bookings-box">
                <i class="fa-regular fa-calendar-xmark"></i>
                <h3>No bookings found</h3>
                <p>No records matched your search or filter criteria.</p>
            </asp:Panel>

            <asp:Repeater ID="rptBookings" runat="server" OnItemCommand="rptBookings_ItemCommand">
                <HeaderTemplate>
                    <table class="bookings-table">
                        <thead>
                            <tr>
                                <th>Booking ID</th>
                                <th>Tenant</th>
                                <th>Room</th>
                                <th>Move-In Date</th>
                                <th>Monthly Rent</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <td><strong>#BK-<%# Eval("BookingId") %></strong></td>
                        <td>
                            <div class="tenant-cell">
                                <img src='<%# ResolveUrl(Eval("TenantImage").ToString()) %>' alt='<%# Eval("FullName") %>' class="tenant-thumb" />
                                <div class="tenant-name-meta">
                                    <h4><%# Eval("FullName") %></h4>
                                    <p><%# Eval("Phone") %></p>
                                </div>
                            </div>
                        </td>
                        <td>
                            <strong style="color: #0f172a;"><%# Eval("RoomTitle") %></strong><br />
                            <small style="color: #94a3b8;"><%# Eval("Address") %></small>
                        </td>
                        <td><%# Eval("MoveInDate", "{0:dd MMM yyyy}") %></td>
                        <td><strong>&#8377;<%# Eval("PricePerNight", "{0:N0}") %></strong></td>
                        <td>
                            <span class='<%# "status-pill " + GetStatusClass(Eval("BookingStatus").ToString()) %>'>
                                <%# Eval("BookingStatus") %>
                            </span>
                        </td>
                        <td>
                            <div class="actions-cell">
                                <a href='<%# ResolveUrl("~/Owner/OwnerRoomDetails.aspx?id=" + Eval("RoomId")) %>' class="btn-table-action btn-action-view">
                                    <i class="fa-regular fa-eye"></i> Details
                                </a>

                                <asp:LinkButton ID="btnCheckout" runat="server" CssClass="btn-table-action btn-action-end"
                                    CommandName="CompleteStay" CommandArgument='<%# Eval("BookingId") %>'
                                    Visible='<%# Eval("BookingStatus").ToString() == "Active" %>'
                                    OnClientClick="return confirm('Mark this booking as Completed?');">
                                    <i class="fa-solid fa-arrow-right-from-bracket"></i> Check-Out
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
</asp:Content>
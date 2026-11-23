<%@ Page Title="My Bookings" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="MyBookings.aspx.cs" Inherits="RentalStay.MyBookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .bookings-container {
            max-width: 1180px;
            margin: 30px auto 60px auto;
            padding: 0 20px;
        }

        .page-header {
            margin-bottom: 24px;
        }

        .page-header h1 {
            font-size: 26px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .page-header p {
            font-size: 13px;
            color: #64748b;
        }

        /* Top Action Bar (Tabs & Search) */
        .controls-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
            flex-wrap: wrap;
            gap: 16px;
        }

        .status-tabs {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: #ffffff;
            padding: 6px;
            border-radius: 12px;
            border: 1px solid var(--border);
        }

        .tab-btn {
            background: transparent;
            border: none;
            padding: 8px 18px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            color: #64748b;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: all 0.2s ease;
            white-space: nowrap;
        }

        .tab-btn:hover {
            color: var(--primary);
            background: #f8fafc;
        }

        .tab-btn.active {
            background-color: #eafaf1 !important;
            color: #196f3d !important;
            font-weight: 700;
        }

        .search-filter-group {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .search-box-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .search-box-wrapper i {
            position: absolute;
            left: 14px;
            color: #94a3b8;
            font-size: 13px;
        }

        .search-input {
            padding: 9px 14px 9px 36px;
            border: 1px solid var(--border);
            border-radius: 10px;
            font-size: 13px;
            color: #1e293b;
            outline: none;
            background: #ffffff;
            width: 220px;
        }

        .search-input:focus {
            border-color: var(--primary);
        }

        .filter-btn-outline {
            display: flex;
            align-items: center;
            gap: 6px;
            padding: 9px 16px;
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            color: #475569;
            cursor: pointer;
        }

        /* Booking Cards */
        .booking-item-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .booking-item-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(0, 0, 0, 0.05);
        }

        .booking-left-col {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .booking-img-wrapper {
            width: 140px;
            height: 100px;
            min-width: 140px;
            border-radius: 12px;
            overflow: hidden;
        }

        .booking-img-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .booking-info h3 {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .booking-loc {
            font-size: 12px;
            color: #64748b;
            display: flex;
            align-items: center;
            gap: 5px;
            margin-bottom: 10px;
        }

        .booking-specs-row {
            display: flex;
            align-items: center;
            gap: 14px;
            font-size: 12px;
            color: #64748b;
        }

        .booking-specs-row span {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .booking-specs-row i {
            color: #94a3b8;
            font-size: 12px;
        }

        /* Right Meta & Actions */
        .booking-right-col {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            justify-content: space-between;
            min-height: 95px;
        }

        .dates-meta {
            text-align: right;
            font-size: 11px;
            line-height: 1.4;
        }

        .dates-meta .label {
            color: #94a3b8;
            text-transform: uppercase;
            font-weight: 700;
            font-size: 9px;
            letter-spacing: 0.5px;
        }

        .dates-meta .val {
            color: #1e293b;
            font-weight: 600;
            margin-bottom: 4px;
        }

        .status-actions-group {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        /* Status Badges */
        .badge-status {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 4px;
        }

        .status-pending {
            background-color: #fff7ed;
            color: #ea580c;
        }

        .status-approved {
            background-color: #f0fdf4;
            color: #16a34a;
        }

        .status-rejected {
            background-color: #fef2f2;
            color: #dc2626;
        }

        .btn-view-card {
            background: #ffffff;
            border: 1px solid var(--border);
            color: #334155;
            padding: 6px 14px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            text-decoration: none;
            transition: all 0.2s;
        }

        .btn-view-card:hover {
            border-color: var(--primary);
            color: var(--primary);
        }

        .empty-requests-box {
            background: #ffffff;
            border-radius: 16px;
            border: 1px dashed var(--border);
            padding: 50px 20px;
            text-align: center;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="bookings-container">
        
        <div class="page-header">
            <h1>My Bookings / Requests</h1>
            <p>Track all your room booking requests in one place.</p>
        </div>

        <!-- Controls Bar -->
        <div class="controls-bar">
            <!-- Filter Tabs (Direct Text on LinkButtons) -->
            <div class="status-tabs">
                <asp:LinkButton ID="btnTabAll" runat="server" CssClass="tab-btn active" OnClick="StatusTab_Click" CommandArgument="All">All (0)</asp:LinkButton>
                <asp:LinkButton ID="btnTabPending" runat="server" CssClass="tab-btn" OnClick="StatusTab_Click" CommandArgument="Pending">Pending (0)</asp:LinkButton>
                <asp:LinkButton ID="btnTabApproved" runat="server" CssClass="tab-btn" OnClick="StatusTab_Click" CommandArgument="Approved">Approved (0)</asp:LinkButton>
                <asp:LinkButton ID="btnTabRejected" runat="server" CssClass="tab-btn" OnClick="StatusTab_Click" CommandArgument="Rejected">Rejected (0)</asp:LinkButton>
            </div>

            <!-- Search Field -->
            <div class="search-filter-group">
                <div class="search-box-wrapper">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <asp:TextBox ID="txtSearchBookings" runat="server" CssClass="search-input" placeholder="Search bookings..." AutoPostBack="true" OnTextChanged="txtSearchBookings_TextChanged"></asp:TextBox>
                </div>
                <button type="button" class="filter-btn-outline"><i class="fa-solid fa-sliders"></i> Filter</button>
            </div>
        </div>

        <!-- Empty State Panel -->
        <asp:Panel ID="pnlNoBookings" runat="server" Visible="false" CssClass="empty-requests-box">
            <i class="fa-regular fa-calendar-xmark" style="font-size: 42px; color: #94a3b8; margin-bottom: 12px;"></i>
            <h3 style="font-size: 16px; color: #1e293b; margin-bottom: 6px;">No booking requests found</h3>
            <p style="font-size: 13px; color: #64748b;">You haven't requested any rooms yet or no records match your filter.</p>
        </asp:Panel>

        <!-- Repeater for Booking Requests List -->
        <asp:Repeater ID="rptBookings" runat="server">
            <ItemTemplate>
                <div class="booking-item-card">
                    
                    <!-- Left Section: Room Info -->
                    <div class="booking-left-col">
                        <div class="booking-img-wrapper">
                            <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Title") %>' />
                        </div>
                        <div class="booking-info">
                            <h3><%# Eval("Title") %></h3>
                            <div class="booking-loc">
                                <i class="fa-solid fa-location-dot"></i> <%# Eval("Address") %>, <%# Eval("City") %>
                            </div>
                            <div class="booking-specs-row">
                                <span><i class="fa-solid fa-bed"></i> 1 Bed</span>
                                <span><i class="fa-solid fa-bath"></i> 1 Bath</span>
                                <span><i class="fa-solid fa-vector-square"></i> 150 sq.ft</span>
                                <span><i class="fa-solid fa-stairs"></i> 2nd Floor</span>
                            </div>
                        </div>
                    </div>

                    <!-- Right Section: Meta & Status -->
                    <div class="booking-right-col">
                        <div class="dates-meta">
                            <div class="label">Request Date</div>
                            <div class="val"><%# Eval("CreatedAt", "{0:dd MMM yyyy}") %></div>
                            <div class="label">Move-In Date</div>
                            <div class="val"><%# Eval("MoveInDate", "{0:dd MMM yyyy}") %></div>
                        </div>

                        <div class="status-actions-group">
                            <span class='<%# GetStatusClass(Eval("BookingStatus").ToString()) %>'>
                                <%# GetStatusIcon(Eval("BookingStatus").ToString()) %> <%# Eval("BookingStatus") %>
                            </span>

                            <a href='<%# "RoomDetails.aspx?id=" + Eval("RoomId") %>' class="btn-view-card">View Details</a>
                        </div>
                    </div>

                </div>
            </ItemTemplate>
        </asp:Repeater>

    </div>
</asp:Content>
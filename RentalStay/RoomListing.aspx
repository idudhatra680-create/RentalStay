<%@ Page Title="Browse Rooms" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="RoomListing.aspx.cs" Inherits="RentalStay.RoomListing" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .listing-container {
            max-width: 1200px;
            margin: 36px auto 60px auto;
            padding: 0 20px;
        }

        .page-header {
            margin-bottom: 24px;
        }

        .page-header h1 {
            font-size: 26px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .page-header p {
            font-size: 14px;
            color: #64748b;
        }

        /* Filter Bar Card */
        .filter-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 16px;
            padding: 20px 24px;
            margin-bottom: 32px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .filter-grid {
            display: grid;
            grid-template-columns: 2fr 1.2fr 1.2fr 1.2fr auto;
            gap: 14px;
            align-items: end;
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .filter-group label {
            font-size: 12px;
            font-weight: 700;
            color: #475569;
        }

        .filter-control {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 13px;
            color: #0f172a;
            background: #ffffff;
            outline: none;
        }

        .filter-control:focus {
            border-color: var(--primary, #196f3d);
        }

        .filter-actions {
            display: flex;
            gap: 8px;
        }

        .btn-filter {
            padding: 10px 20px;
            background: var(--primary, #196f3d);
            color: #ffffff;
            border: none;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-filter:hover {
            background: var(--primary-dark, #145a32);
        }

        .btn-reset {
            padding: 10px 16px;
            background: #f1f5f9;
            color: #475569;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-reset:hover {
            background: #e2e8f0;
        }

        /* Results Bar */
        .results-meta {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 18px;
            font-size: 14px;
            font-weight: 600;
            color: #475569;
        }

        /* Rooms Grid */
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
            display: flex;
            flex-direction: column;
        }

        .room-card:hover {
            transform: translateY(-4px);
        }

        .room-img-wrap {
            position: relative;
            height: 205px;
            width: 100%;
        }

        .room-img-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .room-type-badge {
            position: absolute;
            top: 12px;
            left: 12px;
            background: rgba(15, 23, 42, 0.8);
            color: #ffffff;
            font-size: 11px;
            font-weight: 600;
            padding: 4px 10px;
            border-radius: 6px;
        }

        .room-body {
            padding: 20px;
            display: flex;
            flex-direction: column;
            flex: 1;
        }

        .room-title {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .room-location {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .room-desc {
            font-size: 13px;
            color: #64748b;
            line-height: 1.45;
            margin-bottom: 16px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            flex: 1;
        }

        .room-footer {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding-top: 14px;
            border-top: 1px solid #f1f5f9;
        }

        .room-price {
            font-size: 17px;
            font-weight: 800;
            color: var(--primary, #196f3d);
        }

        .room-price span {
            font-size: 12px;
            font-weight: 500;
            color: #64748b;
        }

        .btn-view-room {
            text-decoration: none;
            background: var(--primary-soft, #eafaf1);
            color: var(--primary, #196f3d);
            font-size: 13px;
            font-weight: 700;
            padding: 8px 14px;
            border-radius: 8px;
            transition: background 0.2s, color 0.2s;
        }

        .btn-view-room:hover {
            background: var(--primary, #196f3d);
            color: #ffffff;
        }

        .empty-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 48px 20px;
            text-align: center;
            color: #64748b;
        }

        @media (max-width: 992px) {
            .filter-grid { grid-template-columns: 1fr 1fr; }
            .rooms-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 640px) {
            .filter-grid { grid-template-columns: 1fr; }
            .rooms-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="listing-container">
        <div class="page-header">
            <h1>Browse Available Rooms</h1>
            <p>Explore admin-verified PGs, private rooms, and rental apartments.</p>
        </div>

        <!-- Search & Filter Bar -->
        <div class="filter-card">
            <div class="filter-grid">
                <div class="filter-group">
                    <label>Search Keyword</label>
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="filter-control" placeholder="Search by room title, area, or description..."></asp:TextBox>
                </div>

                <div class="filter-group">
                    <label>City</label>
                    <asp:DropDownList ID="ddlCity" runat="server" CssClass="filter-control">
                        <asp:ListItem Text="All Cities" Value=""></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="filter-group">
                    <label>Room Type</label>
                    <asp:DropDownList ID="ddlRoomType" runat="server" CssClass="filter-control">
                        <asp:ListItem Text="All Types" Value=""></asp:ListItem>
                        <asp:ListItem Text="Private Room" Value="Private Room"></asp:ListItem>
                        <asp:ListItem Text="Shared Room" Value="Shared Room"></asp:ListItem>
                        <asp:ListItem Text="PG" Value="PG"></asp:ListItem>
                        <asp:ListItem Text="1 BHK" Value="1 BHK"></asp:ListItem>
                        <asp:ListItem Text="2 BHK" Value="2 BHK"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="filter-group">
                    <label>Max Monthly Rent</label>
                    <asp:DropDownList ID="ddlMaxBudget" runat="server" CssClass="filter-control">
                        <asp:ListItem Text="Any Budget" Value="0"></asp:ListItem>
                        <asp:ListItem Text="Up to ₹5,000" Value="5000"></asp:ListItem>
                        <asp:ListItem Text="Up to ₹10,000" Value="10000"></asp:ListItem>
                        <asp:ListItem Text="Up to ₹15,000" Value="15000"></asp:ListItem>
                        <asp:ListItem Text="Up to ₹25,000" Value="25000"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="filter-actions">
                    <asp:Button ID="btnFilter" runat="server" Text="Search" CssClass="btn-filter" OnClick="btnFilter_Click" />
                    <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn-reset" OnClick="btnReset_Click" CausesValidation="false" />
                </div>
            </div>
        </div>

        <!-- Results Count -->
        <div class="results-meta">
            <span>Showing <asp:Label ID="lblRoomCount" runat="server" Text="0"></asp:Label> verified properties</span>
        </div>

        <!-- Dynamic Rooms Grid -->
        <div class="rooms-grid">
            <asp:Repeater ID="rptRooms" runat="server">
                <ItemTemplate>
                    <div class="room-card">
                        <div class="room-img-wrap">
                            <img src='<%# ResolveUrl(string.IsNullOrEmpty(Eval("ImageUrl")?.ToString()) ? "~/Images/default-room.jpg" : Eval("ImageUrl").ToString()) %>' alt="Room Image" />
                            <span class="room-type-badge"><%# Eval("RoomType") %></span>
                        </div>
                        <div class="room-body">
                            <div class="room-title"><%# Eval("Title") %></div>
                            <div class="room-location">
                                <i class="fa-solid fa-location-dot" style="color: #196f3d;"></i>
                                <%# Eval("Address") %>, <%# Eval("City") %>
                            </div>
                            <div class="room-desc"><%# Eval("Description") %></div>
                            <div class="room-footer">
                                <div class="room-price">₹<%# Eval("RentAmount", "{0:N0}") %> <span>/ month</span></div>
                                <a href='RoomDetails.aspx?RoomId=<%# Eval("RoomId") %>' class="btn-view-room">View Details</a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Panel ID="pnlNoRooms" runat="server" Visible="false" CssClass="empty-box">
            <i class="fa-solid fa-house-circle-xmark" style="font-size: 32px; color: #94a3b8; margin-bottom: 12px;"></i>
            <h3 style="font-size: 18px; color: #0f172a; margin-bottom: 6px;">No Rooms Found</h3>
            <p style="font-size: 14px;">Try adjusting your city, budget, or keyword filters to see more results.</p>
        </asp:Panel>
    </div>
</asp:Content>
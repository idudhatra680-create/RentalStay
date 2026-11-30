<%@ Page Title="My Rooms" Language="C#" MasterPageFile="~/Owner/Owner.Master" AutoEventWireup="true" CodeBehind="MyRooms.aspx.cs" Inherits="RentalStay.Owner.MyRooms" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .rooms-page-container {
            width: 100%;
            max-width: 100%;
            margin: 0;
            padding: 0;
        }

        .rooms-header-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
            width: 100%;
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

        .btn-add-room {
            background-color: var(--primary);
            color: #ffffff;
            padding: 10px 20px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: background 0.2s;
        }

        .btn-add-room:hover {
            background-color: var(--primary-dark);
        }

        /* Room Cards */
        .room-card-item {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 22px 28px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 24px;
            margin-bottom: 20px;
            width: 100%;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            transition: box-shadow 0.2s;
        }

        .room-card-item:hover {
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.05);
        }

        .room-left-group {
            display: flex;
            align-items: center;
            gap: 20px;
            flex: 1;
        }

        .room-img-wrapper {
            width: 200px;
            height: 130px;
            min-width: 200px;
            border-radius: 12px;
            overflow: hidden;
        }

        .room-img-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .room-details-box {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .room-details-box h3 {
            font-size: 17px;
            font-weight: 700;
            color: #0f172a;
        }

        .room-address {
            font-size: 12px;
            color: #64748b;
            display: flex;
            align-items: center;
            gap: 5px;
            margin-bottom: 8px;
        }

        .room-specs-row {
            display: flex;
            align-items: center;
            gap: 16px;
            font-size: 12px;
            color: #64748b;
        }

        .room-specs-row span {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .room-specs-row i {
            color: #94a3b8;
            font-size: 12px;
        }

        /* Right Group */
        .room-right-group {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            justify-content: space-between;
            min-height: 120px;
            min-width: 280px;
        }

        .price-badge-row {
            text-align: right;
        }

        .room-price-val {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
        }

        .room-price-val small {
            font-size: 12px;
            color: #64748b;
            font-weight: 500;
        }

        .status-pill {
            display: inline-block;
            padding: 3px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            margin-top: 4px;
        }

        .status-available {
            background-color: #eafaf1;
            color: #196f3d;
        }

        .status-occupied {
            background-color: #eff6ff;
            color: #2563eb;
        }

        .status-pending {
            background-color: #fff7ed;
            color: #ea580c;
        }

        .status-rejected {
            background-color: #fef2f2;
            color: #dc2626;
        }

        .actions-meta-row {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .listed-date-text {
            font-size: 10px;
            color: #94a3b8;
            line-height: 1.3;
            text-align: right;
            margin-right: 4px;
        }

        .btn-card-action {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 6px 14px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            border: 1px solid var(--border);
            background: #ffffff;
            transition: all 0.2s;
        }

        /* View Button Styling */
        .btn-view {
            color: #0284c7;
            border-color: #bae6fd;
            background-color: #f0f9ff;
        }

        .btn-view:hover {
            background-color: #e0f2fe;
            border-color: #38bdf8;
            color: #0369a1;
        }

        .btn-edit {
            color: #475569;
        }

        .btn-edit:hover {
            border-color: var(--primary);
            color: var(--primary);
        }

        .btn-delete {
            color: #ef4444;
        }

        .btn-delete:hover {
            background-color: #fef2f2;
            border-color: #fca5a5;
        }

        .empty-rooms-box {
            background: #ffffff;
            border: 1px dashed var(--border);
            border-radius: 16px;
            padding: 60px 20px;
            text-align: center;
            width: 100%;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="rooms-page-container">
        
        <!-- Page Header -->
        <div class="rooms-header-row">
            <div class="header-title-meta">
                <h1>My Rooms</h1>
                <p>Manage all the rooms you have listed.</p>
            </div>
            <a href='<%= ResolveUrl("~/Owner/AddRoom.aspx") %>' class="btn-add-room">
                <i class="fa-solid fa-plus"></i> Add New Room
            </a>
        </div>

        <!-- Empty State Container -->
        <asp:Panel ID="pnlNoRooms" runat="server" Visible="false" CssClass="empty-rooms-box">
            <i class="fa-solid fa-bed" style="font-size: 42px; color: #94a3b8; margin-bottom: 12px;"></i>
            <h3 style="font-size: 16px; color: #1e293b; margin-bottom: 6px;">No rooms listed yet</h3>
            <p style="font-size: 13px; color: #64748b; margin-bottom: 16px;">You have not listed any property or rooms for rent.</p>
            <a href='<%= ResolveUrl("~/Owner/AddRoom.aspx") %>' class="btn-add-room">Add Your First Room</a>
        </asp:Panel>

        <!-- Room Listing Repeater -->
        <asp:Repeater ID="rptMyRooms" runat="server" OnItemCommand="rptMyRooms_ItemCommand">
            <ItemTemplate>
                <div class="room-card-item">
                    
                    <!-- Left: Thumbnail & Details -->
                    <div class="room-left-group">
                        <div class="room-img-wrapper">
                            <img src='<%# ResolveUrl(string.IsNullOrEmpty(Eval("ImageUrl")?.ToString()) ? "~/Images/default-room.jpg" : Eval("ImageUrl").ToString()) %>'
                                 onerror="this.src='https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=600&q=80';"
                                 alt='<%# Eval("Title") %>' />
                        </div>
                        <div class="room-details-box">
                            <h3><%# Eval("Title") %></h3>
                            <div class="room-address">
                                <i class="fa-solid fa-location-dot"></i> <%# Eval("Address") %>, <%# Eval("City") %>
                            </div>
                            <div class="room-specs-row">
                                <span><i class="fa-solid fa-bed"></i> <%# Eval("RoomType") %></span>
                                <span><i class="fa-solid fa-bath"></i> Attached Bath</span>
                                <span><i class="fa-solid fa-vector-square"></i> <%# Eval("RoomSize") %> sq.ft</span>
                                <span><i class="fa-solid fa-stairs"></i> <%# Eval("Floor") %></span>
                            </div>
                        </div>
                    </div>

                    <!-- Right: Price, Status & Actions -->
                    <div class="room-right-group">
                        <div class="price-badge-row">
                            <div class="room-price-val">
                                &#8377;<%# Eval("PricePerNight", "{0:N0}") %> <small>/ month</small>
                            </div>
                            <span class='<%# "status-pill " + GetStatusBadgeClass(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </div>

                        <div class="actions-meta-row">
                            <div class="listed-date-text">
                                Listed<br />on <%# Eval("CreatedAt", "{0:dd MMM yyyy}") %>
                            </div>

                            <!-- View Details Button -->
                            <a href='<%# ResolveUrl("~/Owner/OwnerRoomDetails.aspx?id=" + Eval("RoomId")) %>' class="btn-card-action btn-view">
                                <i class="fa-regular fa-eye"></i> View
                            </a>

                            <!-- Edit Details Button -->
                            <a href='<%# ResolveUrl("~/Owner/EditRoom.aspx?id=" + Eval("RoomId")) %>' class="btn-card-action btn-edit">
                                <i class="fa-solid fa-pen"></i> Edit
                            </a>

                            <!-- Delete Room Button -->
                            <asp:LinkButton ID="btnDeleteRoom" runat="server" CssClass="btn-card-action btn-delete" 
                                CommandName="DeleteRoom" CommandArgument='<%# Eval("RoomId") %>'
                                OnClientClick="return confirm('Are you sure you want to delete this room?');">
                                <i class="fa-solid fa-trash-can"></i> Delete
                            </asp:LinkButton>
                        </div>
                    </div>

                </div>
            </ItemTemplate>
        </asp:Repeater>

    </div>
</asp:Content>
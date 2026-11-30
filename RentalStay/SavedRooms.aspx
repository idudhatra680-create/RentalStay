<%@ Page Title="Saved Rooms" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="SavedRooms.aspx.cs" Inherits="RentalStay.SavedRooms" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .saved-container {
            max-width: 1200px;
            margin: 40px auto 60px auto;
            padding: 0 20px;
        }

        .saved-header {
            margin-bottom: 28px;
        }

        .saved-header h1 {
            font-size: 26px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .saved-header p {
            font-size: 14px;
            color: #64748b;
        }

        .alert-banner {
            padding: 12px 18px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 22px;
            background: #eafaf1;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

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

        .room-img-wrap {
            position: relative;
            height: 200px;
            width: 100%;
        }

        .room-img-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .btn-remove-saved {
            position: absolute;
            top: 12px;
            right: 12px;
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: #ffffff;
            color: #ef4444;
            border: none;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            cursor: pointer;
            text-decoration: none;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.12);
        }

        .btn-remove-saved:hover {
            background: #fef2f2;
        }

        .room-badge {
            position: absolute;
            bottom: 12px;
            left: 12px;
            background: rgba(15, 23, 42, 0.78);
            color: #ffffff;
            font-size: 11px;
            font-weight: 600;
            padding: 4px 10px;
            border-radius: 6px;
        }

        .room-body {
            padding: 20px;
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
            margin-bottom: 14px;
            display: flex;
            align-items: center;
            gap: 6px;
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

        .empty-state-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 50px 20px;
            text-align: center;
            color: #64748b;
        }

        .btn-explore {
            display: inline-block;
            margin-top: 14px;
            background: var(--primary, #196f3d);
            color: #ffffff;
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
            padding: 10px 20px;
            border-radius: 8px;
        }

        @media (max-width: 992px) {
            .rooms-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 640px) {
            .rooms-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="saved-container">
        <div class="saved-header">
            <h1>Saved Rooms</h1>
            <p>Your shortlisted rooms and PGs saved for quick access.</p>
        </div>

        <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert-banner">
            <asp:Label ID="lblAlert" runat="server"></asp:Label>
        </asp:Panel>

        <div class="rooms-grid">
            <asp:Repeater ID="rptSavedRooms" runat="server" OnItemCommand="rptSavedRooms_ItemCommand">
                <ItemTemplate>
                    <div class="room-card">
                        <div class="room-img-wrap">
                            <img src='<%# ResolveUrl(string.IsNullOrEmpty(Eval("ImageUrl")?.ToString()) ? "~/Images/default-room.jpg" : Eval("ImageUrl").ToString()) %>' alt="Room Image" />
                            <asp:LinkButton ID="btnRemove" runat="server" CssClass="btn-remove-saved" ToolTip="Remove from Saved"
                                CommandName="RemoveSaved" CommandArgument='<%# Eval("SavedId") %>'
                                OnClientClick="return confirm('Remove this room from your saved list?');">
                                <i class="fa-solid fa-heart"></i>
                            </asp:LinkButton>
                            <span class="room-badge"><%# Eval("RoomType") %></span>
                        </div>
                        <div class="room-body">
                            <div class="room-title"><%# Eval("Title") %></div>
                            <div class="room-location">
                                <i class="fa-solid fa-location-dot" style="color: #196f3d;"></i>
                                <%# Eval("Address") %>, <%# Eval("City") %>
                            </div>
                            <div class="room-footer">
                                <div class="room-price">₹<%# Eval("PricePerNight", "{0:N0}") %> <span>/ month</span></div>
                                <a href='RoomDetails.aspx?RoomId=<%# Eval("RoomId") %>' class="btn-view-room">View Details</a>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="empty-state-box">
            <i class="fa-regular fa-heart" style="font-size: 34px; color: #94a3b8; margin-bottom: 12px;"></i>
            <h3 style="font-size: 18px; color: #0f172a; margin-bottom: 6px;">No Saved Rooms Yet</h3>
            <p style="font-size: 14px;">Click "Save to Wishlist" on any room details page to shortlist it here.</p>
            <a href="RoomListing.aspx" class="btn-explore">Browse Available Rooms</a>
        </asp:Panel>
    </div>
</asp:Content>
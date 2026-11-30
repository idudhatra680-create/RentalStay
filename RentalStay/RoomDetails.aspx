<%@ Page Title="Room Details" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="RoomDetails.aspx.cs" Inherits="RentalStay.RoomDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .details-container {
            max-width: 1140px;
            margin: 36px auto 60px auto;
            padding: 0 20px;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            font-weight: 700;
            color: #475569;
            text-decoration: none;
            margin-bottom: 20px;
        }

        .back-link:hover {
            color: var(--primary, #196f3d);
        }

        .details-grid {
            display: grid;
            grid-template-columns: 1.7fr 1fr;
            gap: 28px;
            align-items: start;
        }

        .main-card, .booking-sidebar {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.03);
        }

        .hero-image-box {
            position: relative;
            width: 100%;
            height: 380px;
            background: #f1f5f9;
        }

        .hero-image-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .type-pill {
            position: absolute;
            top: 16px;
            left: 16px;
            background: rgba(15, 23, 42, 0.85);
            color: #ffffff;
            font-size: 12px;
            font-weight: 700;
            padding: 6px 14px;
            border-radius: 8px;
        }

        .verified-pill {
            position: absolute;
            top: 16px;
            right: 16px;
            background: #dcfce7;
            color: #166534;
            font-size: 12px;
            font-weight: 700;
            padding: 6px 12px;
            border-radius: 8px;
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        .main-body {
            padding: 28px 32px;
        }

        .room-heading {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 8px;
        }

        .room-address {
            font-size: 14px;
            color: #64748b;
            margin-bottom: 22px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .section-divider {
            height: 1px;
            background: #f1f5f9;
            margin: 22px 0;
        }

        .sub-title {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 12px;
        }

        .description-text {
            font-size: 14px;
            color: #475569;
            line-height: 1.7;
            white-space: pre-line;
        }

        .amenities-list {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .amenity-chip {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            color: #334155;
            font-size: 13px;
            font-weight: 600;
            padding: 8px 14px;
            border-radius: 8px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        /* Right Sidebar */
        .booking-sidebar {
            padding: 28px;
            position: sticky;
            top: 95px;
        }

        .price-header {
            display: flex;
            align-items: baseline;
            gap: 6px;
            margin-bottom: 6px;
        }

        .price-amount {
            font-size: 28px;
            font-weight: 800;
            color: var(--primary, #196f3d);
        }

        .price-period {
            font-size: 13px;
            font-weight: 600;
            color: #64748b;
        }

        .deposit-note {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 20px;
        }

        .owner-box {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 16px;
            margin-bottom: 22px;
        }

        .owner-label {
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            color: #94a3b8;
            margin-bottom: 6px;
        }

        .owner-name {
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .owner-contact {
            font-size: 13px;
            color: #475569;
        }

        .btn-book-now {
            display: block;
            width: 100%;
            text-align: center;
            background: var(--primary, #196f3d);
            color: #ffffff;
            text-decoration: none;
            font-size: 15px;
            font-weight: 700;
            padding: 13px 20px;
            border-radius: 10px;
            margin-bottom: 12px;
            transition: background 0.2s;
        }

        .btn-book-now:hover {
            background: var(--primary-dark, #145a32);
        }

        .btn-save-room {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            width: 100%;
            background: #ffffff;
            color: #334155;
            border: 1px solid #cbd5e1;
            font-size: 14px;
            font-weight: 600;
            padding: 11px 20px;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-save-room:hover {
            border-color: #ef4444;
            color: #ef4444;
            background: #fef2f2;
        }

        .alert-msg {
            margin-top: 14px;
            padding: 10px 14px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            background: #eafaf1;
            color: #166534;
            border: 1px solid #bbf7d0;
            text-align: center;
        }

        @media (max-width: 900px) {
            .details-grid {
                grid-template-columns: 1fr;
            }
            .booking-sidebar {
                position: static;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="details-container">
        <a href="RoomListing.aspx" class="back-link">
            <i class="fa-solid fa-arrow-left"></i> Back to Browse Rooms
        </a>

        <div class="details-grid">
            <!-- Left Main Property Details -->
            <div class="main-card">
                <div class="hero-image-box">
                    <asp:Image ID="imgRoom" runat="server" ImageUrl="~/Images/default-room.jpg" AlternateText="Room Photo" />
                    <span class="type-pill"><asp:Label ID="lblRoomType" runat="server" Text="Private Room"></asp:Label></span>
                    <span class="verified-pill"><i class="fa-solid fa-circle-check"></i> Verified Property</span>
                </div>

                <div class="main-body">
                    <h1 class="room-heading"><asp:Label ID="lblTitle" runat="server" Text="Room Title"></asp:Label></h1>
                    <div class="room-address">
                        <i class="fa-solid fa-location-dot" style="color: #196f3d;"></i>
                        <asp:Label ID="lblFullAddress" runat="server" Text="Address, City"></asp:Label>
                    </div>

                    <div class="section-divider"></div>

                    <h3 class="sub-title">Property Description</h3>
                    <p class="description-text"><asp:Label ID="lblDescription" runat="server" Text=""></asp:Label></p>

                    <div class="section-divider"></div>

                    <h3 class="sub-title">Included Facilities &amp; Highlights</h3>
                    <div class="amenities-list">
                        <span class="amenity-chip"><i class="fa-solid fa-wifi" style="color: #196f3d;"></i> High-Speed Wi-Fi</span>
                        <span class="amenity-chip"><i class="fa-solid fa-shield-halved" style="color: #196f3d;"></i> Safe Neighborhood</span>
                        <span class="amenity-chip"><i class="fa-solid fa-bolt" style="color: #196f3d;"></i> 24/7 Power &amp; Water</span>
                        <span class="amenity-chip"><i class="fa-solid fa-bed" style="color: #196f3d;"></i> Ready to Move In</span>
                    </div>
                </div>
            </div>

            <!-- Right Booking & Owner Card -->
            <div class="booking-sidebar">
                <div class="price-header">
                    <span class="price-amount">₹<asp:Label ID="lblRentAmount" runat="server" Text="0"></asp:Label></span>
                    <span class="price-period">/ month</span>
                </div>
                <div class="deposit-note">
                    Security Deposit: <strong>₹<asp:Label ID="lblDeposit" runat="server" Text="0"></asp:Label></strong>
                </div>

                <div class="owner-box">
                    <div class="owner-label">Listed By Owner</div>
                    <div class="owner-name"><asp:Label ID="lblOwnerName" runat="server" Text="Property Owner"></asp:Label></div>
                    <div class="owner-contact">
                        <i class="fa-solid fa-phone" style="color: #196f3d; margin-right: 6px;"></i>
                        <asp:Label ID="lblOwnerPhone" runat="server" Text="Contact available after booking"></asp:Label>
                    </div>
                </div>

                <asp:HyperLink ID="lnkBookNow" runat="server" CssClass="btn-book-now">
                    <i class="fa-regular fa-calendar-check" style="margin-right: 6px;"></i> Request to Book
                </asp:HyperLink>

                <asp:LinkButton ID="btnSaveRoom" runat="server" CssClass="btn-save-room" OnClick="btnSaveRoom_Click" CausesValidation="false">
                    <i class="fa-regular fa-heart"></i> Save to Wishlist
                </asp:LinkButton>

                <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="alert-msg">
                    <asp:Label ID="lblMessage" runat="server"></asp:Label>
                </asp:Panel>
            </div>
        </div>
    </div>
</asp:Content>
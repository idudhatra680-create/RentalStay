<%@ Page Title="Room Details" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="RoomDetails.aspx.cs" Inherits="RentalStay.RoomDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .details-container {
            max-width: 1200px;
            margin: 24px auto 60px auto;
            padding: 0 20px;
        }

        /* Breadcrumb */
        .breadcrumb-nav {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .breadcrumb-nav a {
            color: #64748b;
            text-decoration: none;
        }

        .breadcrumb-nav a:hover {
            color: var(--primary);
        }

        .breadcrumb-nav span.current {
            color: var(--primary);
            font-weight: 600;
        }

        /* Two-Column Grid Layout */
        .details-layout {
            display: grid;
            grid-template-columns: 1.6fr 1fr;
            gap: 36px;
            align-items: start;
        }

        /* Left Side */
        .room-hero-img-box {
            position: relative;
            width: 100%;
            height: 380px;
            border-radius: 20px;
            overflow: hidden;
            margin-bottom: 36px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.05);
        }

        .room-hero-img-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .badge-status-avail {
            position: absolute;
            top: 18px;
            left: 18px;
            background: #196f3d;
            color: #ffffff;
            font-size: 11px;
            font-weight: 700;
            padding: 6px 14px;
            border-radius: 20px;
        }

        .section-block {
            margin-bottom: 36px;
        }

        .section-block h3 {
            font-size: 18px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 12px;
        }

        .section-block p {
            font-size: 13px;
            color: #64748b;
            line-height: 1.7;
        }

        /* Facilities Grid */
        .facilities-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
            margin-top: 14px;
        }

        .facility-item {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 12px;
            font-weight: 600;
            color: #475569;
        }

        .facility-item i {
            color: #64748b;
            font-size: 14px;
            width: 18px;
            text-align: center;
        }

        /* Location Card */
        .location-card-box {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 20px;
            display: flex;
            gap: 20px;
            margin-top: 14px;
        }

        .map-dummy-box {
            width: 140px;
            min-width: 140px;
            height: 110px;
            background: #e2e8f0;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--primary);
            font-size: 26px;
        }

        .location-info h4 {
            font-size: 14px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 8px;
        }

        .location-info ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .location-info ul li {
            font-size: 12px;
            color: #64748b;
            margin-bottom: 4px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .location-info ul li::before {
            content: "•";
            color: #94a3b8;
            font-size: 14px;
        }

        /* Right Sticky Side: Pricing & Request Card */
        .booking-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 28px;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.03);
            margin-bottom: 24px;
        }

        .tag-room-category {
            display: inline-block;
            background: #eafaf1;
            color: #196f3d;
            font-size: 11px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 6px;
            margin-bottom: 12px;
        }

        .booking-card h2 {
            font-size: 22px;
            font-weight: 800;
            color: #0f172a;
            line-height: 1.25;
            margin-bottom: 6px;
        }

        .booking-location {
            font-size: 12px;
            color: #64748b;
            display: flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 20px;
        }

        .price-section-box {
            display: flex;
            align-items: baseline;
            gap: 8px;
            margin-bottom: 20px;
            padding-bottom: 18px;
            border-bottom: 1px solid #f1f5f9;
        }

        .price-val {
            font-size: 28px;
            font-weight: 800;
            color: #0f172a;
        }

        .price-period {
            font-size: 13px;
            color: #64748b;
        }

        .tag-maintenance {
            font-size: 10px;
            background: #f1f5f9;
            color: #475569;
            padding: 3px 8px;
            border-radius: 6px;
            margin-left: auto;
        }

        .spec-grid-mini {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-bottom: 24px;
            background: #f8fafc;
            padding: 14px;
            border-radius: 12px;
        }

        .spec-item-mini {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 12px;
            color: #475569;
            font-weight: 600;
        }

        .spec-item-mini i {
            color: #94a3b8;
            font-size: 13px;
        }

        .action-sub-heading {
            font-size: 13px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 4px;
        }

        .action-sub-text {
            font-size: 11px;
            color: #64748b;
            margin-bottom: 16px;
        }

        .btn-request-book {
            width: 100%;
            background: #196f3d;
            color: #ffffff;
            border: none;
            padding: 13px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: background 0.2s;
            margin-bottom: 10px;
        }

        .btn-request-book:hover {
            background: #145a32;
        }

        .btn-contact-owner {
            width: 100%;
            background: #ffffff;
            border: 1px solid var(--border);
            color: #334155;
            padding: 11px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: background 0.2s;
        }

        .btn-contact-owner:hover {
            background: #f8fafc;
        }

        .no-payment-note {
            text-align: center;
            font-size: 11px;
            color: #94a3b8;
            margin-top: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
        }

        /* Owner Details Card */
        .owner-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 24px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.02);
        }

        .owner-card h3 {
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 16px;
        }

        .owner-profile-row {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 18px;
        }

        .owner-avatar {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            object-fit: cover;
        }

        .owner-meta h4 {
            font-size: 14px;
            font-weight: 700;
            color: #1e293b;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .badge-verified {
            color: #10b981;
            font-size: 13px;
        }

        .owner-meta p {
            font-size: 11px;
            color: #94a3b8;
            margin-top: 2px;
        }

        .owner-contact-list {
            display: flex;
            flex-direction: column;
            gap: 10px;
            padding-top: 14px;
            border-top: 1px solid #f1f5f9;
        }

        .contact-item-row {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 12px;
            color: #475569;
        }

        .contact-item-row i {
            color: #94a3b8;
            font-size: 14px;
            width: 16px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="details-container">
        
        <!-- Breadcrumb Navigation -->
        <nav class="breadcrumb-nav">
            <a href="UserDashboard.aspx">Home</a>
            <i class="fa-solid fa-chevron-right" style="font-size: 10px;"></i>
            <a href="RoomListing.aspx">Browse Rooms</a>
            <i class="fa-solid fa-chevron-right" style="font-size: 10px;"></i>
            <span class="current">Room Details</span>
        </nav>

        <div class="details-layout">
            
            <!-- Left Side Details Section -->
            <div>
                <!-- Hero Room Image -->
                <div class="room-hero-img-box">
                    <asp:Image ID="imgMainRoom" runat="server" />
                    <span class="badge-status-avail">Available</span>
                </div>

                <!-- About this Room -->
                <div class="section-block">
                    <h3>About this Room</h3>
                    <p id="pDescription" runat="server">
                        Spacious and well-ventilated single room in a premium locality. Perfect for working professionals looking for a comfortable and convenient stay. The room comes with a bed, wardrobe, study table, and chair. Attached balcony with a great view.
                    </p>
                </div>

                <!-- Facilities Grid -->
                <div class="section-block">
                    <h3>Facilities</h3>
                    <div class="facilities-grid">
                        <div class="facility-item"><i class="fa-solid fa-wifi"></i> Wi-Fi</div>
                        <div class="facility-item"><i class="fa-solid fa-bolt"></i> Power Backup</div>
                        <div class="facility-item"><i class="fa-solid fa-droplet"></i> Water Supply</div>
                        <div class="facility-item"><i class="fa-solid fa-soap"></i> Washing Machine</div>
                        <div class="facility-item"><i class="fa-solid fa-utensils"></i> Kitchen Access</div>
                        <div class="facility-item"><i class="fa-solid fa-fire"></i> Geyser</div>
                        <div class="facility-item"><i class="fa-solid fa-door-closed"></i> Wardrobe</div>
                        <div class="facility-item"><i class="fa-solid fa-desktop"></i> Study Table</div>
                        <div class="facility-item"><i class="fa-solid fa-square-parking"></i> Parking</div>
                        <div class="facility-item"><i class="fa-solid fa-shield-halved"></i> 24/7 Security</div>
                    </div>
                </div>

                <!-- Location Information -->
                <div class="section-block">
                    <h3>Location</h3>
                    <div class="location-card-box">
                        <div class="map-dummy-box">
                            <i class="fa-solid fa-location-dot"></i>
                        </div>
                        <div class="location-info">
                            <h4><asp:Label ID="lblLocationSummary" runat="server"></asp:Label></h4>
                            <ul>
                                <li>1.2 km from Koramangala Bus Stop</li>
                                <li>2.5 km from Forum Mall</li>
                                <li>6.3 km from MG Road Metro Station</li>
                                <li>Surrounded by restaurants, cafes & markets</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Side Sidebar -->
            <aside>
                <!-- Booking Card -->
                <div class="booking-card">
                    <span class="tag-room-category">Private Room</span>
                    <h2><asp:Label ID="lblRoomTitle" runat="server"></asp:Label></h2>
                    <div class="booking-location">
                        <i class="fa-solid fa-location-dot"></i>
                        <asp:Label ID="lblAddress" runat="server"></asp:Label>
                    </div>

                    <div class="price-section-box">
                        <span class="price-val">&#8377;<asp:Label ID="lblPrice" runat="server"></asp:Label></span>
                        <span class="price-period">/ month</span>
                        <span class="tag-maintenance">Inclusive of maintenance</span>
                    </div>

                    <div class="spec-grid-mini">
                        <div class="spec-item-mini"><i class="fa-solid fa-bed"></i> 1 Bed</div>
                        <div class="spec-item-mini"><i class="fa-solid fa-bath"></i> 1 Bath</div>
                        <div class="spec-item-mini"><i class="fa-solid fa-vector-square"></i> 150 sq.ft</div>
                        <div class="spec-item-mini"><i class="fa-solid fa-stairs"></i> 2nd Floor</div>
                    </div>

                    <div class="action-sub-heading">Request to Book</div>
                    <div class="action-sub-text">Interested in this room? Send a request to the owner.</div>

                    <asp:Button ID="btnSendRequest" runat="server" Text="Send Booking Request >" CssClass="btn-request-book" OnClick="btnSendRequest_Click" />
                    <button type="button" class="btn-contact-owner"><i class="fa-regular fa-comment-dots"></i> Contact Owner</button>

                    <div class="no-payment-note">
                        <i class="fa-regular fa-circle-check"></i> No payment required now
                    </div>
                </div>

                <!-- Owner Details Card -->
                <div class="owner-card">
                    <h3>Owner Details</h3>
                    <div class="owner-profile-row">
                        <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=120&q=80" alt="Owner Avatar" class="owner-avatar" />
                        <div class="owner-meta">
                            <h4><asp:Label ID="lblOwnerName" runat="server" Text="Jensi Patel"></asp:Label> <i class="fa-solid fa-circle-check badge-verified"></i></h4>
                            <p>Verified Owner • Member since 2022</p>
                        </div>
                    </div>

                    <div class="owner-contact-list">
                        <div class="contact-item-row">
                            <i class="fa-solid fa-phone"></i>
                            <asp:Label ID="lblOwnerPhone" runat="server" Text="+91 98765 43210"></asp:Label>
                        </div>
                        <div class="contact-item-row">
                            <i class="fa-regular fa-envelope"></i>
                            <asp:Label ID="lblOwnerEmail" runat="server" Text="jensi.patel@gmail.com"></asp:Label>
                        </div>
                    </div>
                </div>
            </aside>

        </div>
    </div>
</asp:Content>
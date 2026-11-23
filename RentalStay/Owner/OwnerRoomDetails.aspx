<%@ Page Title="Room Details" Language="C#" MasterPageFile="~/Owner/Owner.Master" AutoEventWireup="true" CodeBehind="OwnerRoomDetails.aspx.cs" Inherits="RentalStay.Owner.OwnerRoomDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .details-container {
            width: 100%;
            margin: 0 auto;
        }

        .back-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 13px;
            font-weight: 600;
            color: #64748b;
            text-decoration: none;
            margin-bottom: 12px;
        }

        .back-link:hover {
            color: var(--primary);
        }

        .header-action-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
        }

        .page-title-box h1 {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .page-title-box p {
            font-size: 13px;
            color: #64748b;
        }

        .btn-header-edit {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 9px 18px;
            border-radius: 8px;
            border: 1px solid var(--border);
            background: #ffffff;
            color: #1e293b;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none;
            transition: all 0.2s;
        }

        .btn-header-edit:hover {
            border-color: var(--primary);
            color: var(--primary);
        }

        /* Top Hero Card */
        .room-hero-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 24px;
            display: grid;
            grid-template-columns: 1.15fr 1fr;
            gap: 28px;
            margin-bottom: 24px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .gallery-box {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .main-img-box {
            width: 100%;
            height: 280px;
            border-radius: 12px;
            overflow: hidden;
        }

        .main-img-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .thumb-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 12px;
        }

        .thumb-box {
            height: 75px;
            border-radius: 8px;
            overflow: hidden;
            border: 1px solid var(--border);
            cursor: pointer;
        }

        .thumb-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .hero-info-box {
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
            gap: 14px;
        }

        .status-badge-hero {
            display: inline-block;
            align-self: flex-start;
            padding: 4px 14px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
        }

        .status-available {
            background-color: #eafaf1;
            color: #196f3d;
        }

        .status-occupied {
            background-color: #eff6ff;
            color: #2563eb;
        }

        .hero-title {
            font-size: 22px;
            font-weight: 800;
            color: #0f172a;
            margin: 0;
        }

        .hero-location {
            font-size: 13px;
            color: #64748b;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .hero-price {
            font-size: 24px;
            font-weight: 800;
            color: #196f3d;
        }

        .hero-price small {
            font-size: 13px;
            color: #64748b;
            font-weight: 500;
        }

        .hero-specs-grid {
            display: flex;
            align-items: center;
            gap: 20px;
            font-size: 13px;
            color: #475569;
            padding-top: 14px;
            border-top: 1px solid #f1f5f9;
        }

        .hero-specs-grid span {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .hero-specs-grid i {
            color: #94a3b8;
        }

        /* 3 Columns Section */
        .info-cards-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
            margin-bottom: 24px;
        }

        .detail-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .detail-card h3 {
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 16px;
        }

        .desc-text {
            font-size: 13px;
            color: #64748b;
            line-height: 1.6;
        }

        /* Facilities list */
        .facility-list {
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .facility-item {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 13px;
            color: #334155;
            font-weight: 600;
        }

        .facility-check-icon {
            width: 20px;
            height: 20px;
            background: #196f3d;
            color: #ffffff;
            border-radius: 4px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 11px;
        }

        /* Key-Value table */
        .kv-table {
            width: 100%;
            border-collapse: collapse;
        }

        .kv-table tr td {
            padding: 8px 0;
            font-size: 12px;
        }

        .kv-table tr td:first-child {
            color: #64748b;
        }

        .kv-table tr td:last-child {
            text-align: right;
            font-weight: 700;
            color: #0f172a;
        }

        /* Bottom Row */
        .bottom-grid {
            display: grid;
            grid-template-columns: 1.6fr 1fr;
            gap: 24px;
        }

        .location-address {
            font-size: 12px;
            color: #64748b;
            display: flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 14px;
        }

        .map-mock-box {
            position: relative;
            height: 220px;
            border-radius: 12px;
            overflow: hidden;
            background: #e2e8f0;
        }

        .map-mock-box iframe {
            width: 100%;
            height: 100%;
            border: 0;
        }

        .btn-view-map-float {
            position: absolute;
            bottom: 14px;
            right: 14px;
            background: #ffffff;
            border: 1px solid var(--border);
            padding: 6px 14px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 700;
            color: #0f172a;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        /* Quick Actions list */
        .action-btns-list {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .btn-action-outline {
            width: 100%;
            padding: 11px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            text-decoration: none;
            cursor: pointer;
            border: 1px solid var(--border);
            background: #ffffff;
            transition: all 0.2s;
        }

        .btn-act-edit {
            border-color: #cbd5e1;
            color: #334155;
        }

        .btn-act-edit:hover {
            border-color: var(--primary);
            color: var(--primary);
        }

        .btn-act-occupied {
            border-color: #93c5fd;
            color: #2563eb;
        }

        .btn-act-occupied:hover {
            background: #eff6ff;
        }

        .btn-act-unavail {
            border-color: #fde047;
            color: #ca8a04;
        }

        .btn-act-unavail:hover {
            background: #fefce8;
        }

        .btn-act-delete {
            border-color: #fca5a5;
            color: #ef4444;
        }

        .btn-act-delete:hover {
            background: #fef2f2;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="details-container">
        
        <!-- Back Link -->
        <a href='<%= ResolveUrl("~/Owner/MyRooms.aspx") %>' class="back-link">
            <i class="fa-solid fa-arrow-left"></i> Back to My Rooms
        </a>

        <!-- Header -->
        <div class="header-action-row">
            <div class="page-title-box">
                <h1>Room Details</h1>
                <p>View and manage your room information.</p>
            </div>
            <asp:HyperLink ID="lnkHeaderEdit" runat="server" CssClass="btn-header-edit">
                <i class="fa-solid fa-pen"></i> Edit Room
            </asp:HyperLink>
        </div>

        <!-- Hero Card -->
        <div class="room-hero-card">
            <!-- Left: Gallery -->
            <div class="gallery-box">
                <div class="main-img-box">
                    <asp:Image ID="imgMain" runat="server" ImageUrl="https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=800&q=80" />
                </div>
                <div class="thumb-row">
                    <div class="thumb-box">
                        <img src="https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=300&q=80" onclick="document.getElementById('<%= imgMain.ClientID %>').src = this.src;" />
                    </div>
                    <div class="thumb-box">
                        <img src="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=300&q=80" onclick="document.getElementById('<%= imgMain.ClientID %>').src = this.src;" />
                    </div>
                    <div class="thumb-box">
                        <img src="https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?auto=format&fit=crop&w=300&q=80" onclick="document.getElementById('<%= imgMain.ClientID %>').src = this.src;" />
                    </div>
                </div>
            </div>

            <!-- Right: Hero Meta -->
            <div class="hero-info-box">
                <asp:Label ID="lblStatusBadge" runat="server" CssClass="status-badge-hero status-available" Text="Available"></asp:Label>
                <h2 class="hero-title"><asp:Label ID="lblRoomTitle" runat="server" Text="Deluxe Room #101"></asp:Label></h2>
                <div class="hero-location">
                    <i class="fa-solid fa-location-dot"></i> <asp:Label ID="lblAddressHeader" runat="server" Text="Koramangala 4th Block, Bangalore, Karnataka"></asp:Label>
                </div>
                <div class="hero-price">
                    &#8377;<asp:Label ID="lblPrice" runat="server" Text="12,000"></asp:Label> <small>/ month</small>
                </div>

                <div class="hero-specs-grid">
                    <span><i class="fa-solid fa-bed"></i> 1 Bed</span>
                    <span><i class="fa-solid fa-bath"></i> 1 Bath</span>
                    <span><i class="fa-solid fa-vector-square"></i> 120 sq.ft</span>
                    <span><i class="fa-solid fa-stairs"></i> 2nd Floor</span>
                </div>
            </div>
        </div>

        <!-- 3 Columns Info Grid -->
        <div class="info-cards-grid">
            
            <!-- Description -->
            <div class="detail-card">
                <h3>Room Description</h3>
                <p class="desc-text">
                    <asp:Label ID="lblDescription" runat="server" Text="A fully furnished deluxe room with attached bathroom, Wi-Fi, and 24x7 water supply. Located in prime area close to metro, cafés and IT parks."></asp:Label>
                </p>
            </div>

            <!-- Facilities -->
            <div class="detail-card">
                <h3>Facilities</h3>
                <div class="facility-list">
                    <div class="facility-item">
                        <div class="facility-check-icon"><i class="fa-solid fa-check"></i></div> Wi-Fi
                    </div>
                    <div class="facility-item">
                        <div class="facility-check-icon"><i class="fa-solid fa-check"></i></div> TV
                    </div>
                    <div class="facility-item">
                        <div class="facility-check-icon"><i class="fa-solid fa-check"></i></div> Air Conditioner
                    </div>
                    <div class="facility-item">
                        <div class="facility-check-icon"><i class="fa-solid fa-check"></i></div> Attached Bathroom
                    </div>
                    <div class="facility-item">
                        <div class="facility-check-icon"><i class="fa-solid fa-check"></i></div> Furnished
                    </div>
                </div>
            </div>

            <!-- Room Info Table -->
            <div class="detail-card">
                <h3>Room Information</h3>
                <table class="kv-table">
                    <tr>
                        <td>Room Type</td>
                        <td><asp:Label ID="lblRoomType" runat="server" Text="Deluxe Room"></asp:Label></td>
                    </tr>
                    <tr>
                        <td>Security Deposit</td>
                        <td>&#8377;<asp:Label ID="lblDeposit" runat="server" Text="24,000"></asp:Label></td>
                    </tr>
                    <tr>
                        <td>Notice Period</td>
                        <td><asp:Label ID="lblNotice" runat="server" Text="1 Month"></asp:Label></td>
                    </tr>
                    <tr>
                        <td>Preferred Tenants</td>
                        <td><asp:Label ID="lblPreferred" runat="server" Text="Any"></asp:Label></td>
                    </tr>
                    <tr>
                        <td>Max. Occupancy</td>
                        <td><asp:Label ID="lblMaxOccupancy" runat="server" Text="2 People"></asp:Label></td>
                    </tr>
                    <tr>
                        <td>Pet Allowed</td>
                        <td><asp:Label ID="lblPetAllowed" runat="server" Text="No"></asp:Label></td>
                    </tr>
                </table>
            </div>

        </div>

        <!-- Bottom: Map & Quick Actions -->
        <div class="bottom-grid">
            
            <div class="detail-card">
                <h3>Location</h3>
                <div class="location-address">
                    <i class="fa-solid fa-location-dot"></i> <asp:Label ID="lblLocationFull" runat="server" Text="Koramangala 4th Block, Bangalore, Karnataka 560034"></asp:Label>
                </div>
                <div class="map-mock-box">
                    <iframe src="https://maps.google.com/maps?q=Koramangala%20Bangalore&t=&z=13&ie=UTF8&iwloc=&output=embed"></iframe>
                    <a href="https://maps.google.com/?q=Koramangala%20Bangalore" target="_blank" class="btn-view-map-float">
                        <i class="fa-regular fa-map"></i> View on Map
                    </a>
                </div>
            </div>

            <div class="detail-card">
                <h3>Quick Actions</h3>
                <div class="action-btns-list">
                    <asp:HyperLink ID="lnkQuickEdit" runat="server" CssClass="btn-action-outline btn-act-edit">
                        <i class="fa-solid fa-pen"></i> Edit Room Details
                    </asp:HyperLink>

                    <asp:Button ID="btnMarkOccupied" runat="server" Text="Mark as Occupied" CssClass="btn-action-outline btn-act-occupied" OnClick="btnMarkOccupied_Click" />

                    <asp:Button ID="btnMarkUnavailable" runat="server" Text="Mark as Unavailable" CssClass="btn-action-outline btn-act-unavail" OnClick="btnMarkUnavailable_Click" />

                    <asp:Button ID="btnDeleteRoom" runat="server" Text="Delete Room" CssClass="btn-action-outline btn-act-delete" OnClick="btnDeleteRoom_Click" OnClientClick="return confirm('Are you sure you want to delete this room?');" />
                </div>
            </div>

        </div>

    </div>
</asp:Content>
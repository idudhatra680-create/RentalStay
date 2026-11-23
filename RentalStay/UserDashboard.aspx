<%@ Page Title="User Dashboard" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="UserDashboard.aspx.cs" Inherits="RentalStay.UserDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .container {
            max-width: 1240px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Hero Section */
        .hero-section {
            padding: 50px 0 30px 0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 40px;
        }

        .hero-text {
            flex: 1.1;
        }

        .hero-text h1 {
            font-size: 52px;
            font-weight: 800;
            color: #0f172a;
            line-height: 1.15;
            margin-bottom: 16px;
        }

        .hero-text p {
            font-size: 15px;
            color: #64748b;
            margin-bottom: 35px;
            max-width: 440px;
        }

        /* Floating Search Box */
        .search-card {
            background: #ffffff;
            border-radius: 16px;
            padding: 10px 14px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            border: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            gap: 16px;
            max-width: 530px;
        }

        .search-field {
            flex: 1;
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 6px 10px;
            border-right: 1px solid #e2e8f0;
        }

        .search-field:last-of-type {
            border-right: none;
        }

        .search-field i {
            color: #94a3b8;
            font-size: 15px;
        }

        .search-field input {
            border: none;
            outline: none;
            width: 100%;
            font-size: 13px;
            color: #1e293b;
        }

        .btn-search {
            background: #196f3d;
            color: #ffffff;
            border: none;
            border-radius: 12px;
            padding: 12px 24px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            white-space: nowrap;
        }

        .btn-search:hover {
            background: #145a32;
        }

        .hero-image-side {
            flex: 1;
            display: flex;
            justify-content: flex-end;
        }

        .hero-img-box {
            width: 100%;
            max-width: 480px;
            height: 330px;
            border-radius: 28px;
            overflow: hidden;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
        }

        .hero-img-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* Recommended Section */
        .section-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin: 50px 0 24px 0;
        }

        .section-header h2 {
            font-size: 22px;
            font-weight: 700;
            color: #0f172a;
        }

        .section-header a {
            font-size: 13px;
            font-weight: 600;
            color: #196f3d;
            text-decoration: none;
        }

        .room-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        .room-card {
            background: #ffffff;
            border-radius: 18px;
            overflow: hidden;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.03);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .room-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 25px rgba(0, 0, 0, 0.08);
        }

        .room-img-wrapper {
            position: relative;
            height: 190px;
            width: 100%;
        }

        .room-img-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .tag-popular {
            position: absolute;
            top: 14px;
            left: 14px;
            background: #196f3d;
            color: #ffffff;
            font-size: 10px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 20px;
            letter-spacing: 0.5px;
        }

        .heart-btn {
            position: absolute;
            top: 14px;
            right: 14px;
            width: 32px;
            height: 32px;
            background: rgba(255, 255, 255, 0.85);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #64748b;
            cursor: pointer;
        }

        .room-details {
            padding: 18px 20px;
        }

        .room-title {
            font-size: 15px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 6px;
        }

        .room-location {
            font-size: 12px;
            color: #64748b;
            display: flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 14px;
        }

        .room-specs {
            display: flex;
            align-items: center;
            gap: 16px;
            border-top: 1px solid #f1f5f9;
            border-bottom: 1px solid #f1f5f9;
            padding: 10px 0;
            margin-bottom: 14px;
            font-size: 12px;
            color: #64748b;
        }

        .room-specs span {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .room-price-box {
            display: flex;
            align-items: baseline;
            gap: 4px;
        }

        .room-price {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
        }

        .price-label {
            font-size: 11px;
            color: #94a3b8;
        }

        /* Why Choose Section */
        .why-choose-section {
            margin-top: 70px;
        }

        .why-choose-section h2 {
            font-size: 22px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 24px;
        }

        .why-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .why-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 24px 20px;
        }

        .why-icon-box {
            width: 44px;
            height: 44px;
            background: #eafaf1;
            color: #196f3d;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            margin-bottom: 16px;
        }

        .why-card h4 {
            font-size: 15px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 8px;
        }

        .why-card p {
            font-size: 12px;
            color: #64748b;
            line-height: 1.5;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        
        <!-- Hero Section -->
        <section class="hero-section">
            <div class="hero-text">
                <h1>Find Your<br />Perfect<br />Room to Stay</h1>
                <p>Discover comfortable and affordable rooms, PGs and more - all in one place.</p>

                <!-- Search Box -->
                <div class="search-card">
                    <div class="search-field">
                        <i class="fa-solid fa-location-dot"></i>
                        <asp:TextBox ID="txtCitySearch" runat="server" placeholder="Search by Location..."></asp:TextBox>
                    </div>
                    <div class="search-field">
                        <i class="fa-regular fa-calendar"></i>
                        <asp:TextBox ID="txtMoveDate" runat="server" TextMode="Date" placeholder="Move-in Date"></asp:TextBox>
                    </div>
                    <asp:Button ID="btnSearch" runat="server" Text="Search Rooms" CssClass="btn-search" OnClick="btnSearch_Click" />
                </div>
            </div>

            <div class="hero-image-side">
                <div class="hero-img-box">
                    <img src="https://images.unsplash.com/photo-1586023492125-27b2c045efd7?auto=format&fit=crop&w=800&q=80" alt="Living Room" />
                </div>
            </div>
        </section>

        <!-- Recommended Section (Dynamic ADO.NET Repeater) -->
        <section>
            <div class="section-header">
                <h2>Recommended For You</h2>
                <a href="RoomListing.aspx">View All</a>
            </div>

            <div class="room-grid">
                <asp:Repeater ID="rptRooms" runat="server">
                    <ItemTemplate>
                        <div class="room-card">
                            <div class="room-img-wrapper">
                                <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Title") %>' />
                                <span class="tag-popular">MOST POPULAR</span>
                                <div class="heart-btn"><i class="fa-regular fa-heart"></i></div>
                            </div>
                            <div class="room-details">
                                <h3 class="room-title"><%# Eval("Title") %></h3>
                                <div class="room-location">
                                    <i class="fa-solid fa-location-dot"></i> <%# Eval("City") %>, <%# Eval("Address") %>
                                </div>
                                <div class="room-specs">
                                    <span><i class="fa-solid fa-bed"></i> 1 Bed</span>
                                    <span><i class="fa-solid fa-bath"></i> 1 Bath</span>
                                    <span><i class="fa-solid fa-vector-square"></i> 120 sq.ft</span>
                                </div>
                                <div class="room-price-box">
                                    <span class="room-price">&#8377;<%# Eval("PricePerNight", "{0:N0}") %></span>
                                    <span class="price-label">/month</span>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </section>

        <!-- Why Choose RentRoom Section -->
        <section class="why-choose-section">
            <h2>Why Choose RentRoom?</h2>
            <div class="why-grid">
                <div class="why-card">
                    <div class="why-icon-box"><i class="fa-solid fa-shield-halved"></i></div>
                    <h4>Verified Listings</h4>
                    <p>All rooms are verified for your safety and peace of mind.</p>
                </div>
                <div class="why-card">
                    <div class="why-icon-box"><i class="fa-solid fa-tags"></i></div>
                    <h4>Best Prices</h4>
                    <p>Compare prices and find the best deals that fit your budget.</p>
                </div>
                <div class="why-card">
                    <div class="why-icon-box"><i class="fa-solid fa-calendar-check"></i></div>
                    <h4>Easy Booking</h4>
                    <p>Book your favorite room quickly and securely online.</p>
                </div>
                <div class="why-card">
                    <div class="why-icon-box"><i class="fa-solid fa-headset"></i></div>
                    <h4>24/7 Support</h4>
                    <p>Our support team is always here to help you anytime.</p>
                </div>
            </div>
        </section>

    </div>
</asp:Content>
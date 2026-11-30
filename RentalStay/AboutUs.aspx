<%@ Page Title="About Us" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="RentalStay.AboutUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .about-container {
            max-width: 1140px;
            margin: 40px auto 80px auto;
            padding: 0 20px;
            box-sizing: border-box;
        }

        .about-hero {
            text-align: center;
            margin-bottom: 50px;
        }

        .about-hero span.badge {
            display: inline-block;
            background: #eafaf1;
            color: #196f3d;
            font-size: 11px;
            font-weight: 700;
            padding: 6px 14px;
            border-radius: 20px;
            letter-spacing: 0.5px;
            text-transform: uppercase;
            margin-bottom: 12px;
        }

        .about-hero h1 {
            font-size: 36px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 12px;
        }

        .about-hero p {
            font-size: 15px;
            color: #64748b;
            max-width: 650px;
            margin: 0 auto;
            line-height: 1.6;
        }

        /* 3-Column Highlights Grid */
        .features-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
            margin-bottom: 50px;
        }

        .feature-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 20px;
            padding: 30px 24px;
            text-align: center;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.02);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .feature-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.06);
        }

        .feature-icon {
            width: 58px;
            height: 58px;
            margin: 0 auto 18px auto;
            border-radius: 16px;
            background: #eafaf1;
            color: #196f3d;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .feature-card h3 {
            font-size: 17px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 8px;
        }

        .feature-card p {
            font-size: 13px;
            color: #64748b;
            line-height: 1.6;
            margin: 0;
        }

        /* Mission & Vision Section */
        .mission-vision-box {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 20px;
            padding: 40px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 36px;
            margin-bottom: 50px;
        }

        .mv-item h2 {
            font-size: 20px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .mv-item h2 i {
            color: #196f3d;
        }

        .mv-item p {
            font-size: 13px;
            color: #64748b;
            line-height: 1.7;
        }

        /* Stats Row */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            background: #f8fafc;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 20px;
            padding: 30px;
            text-align: center;
        }

        .stat-item h3 {
            font-size: 28px;
            font-weight: 800;
            color: #196f3d;
            margin-bottom: 4px;
        }

        .stat-item p {
            font-size: 12px;
            font-weight: 600;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin: 0;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="about-container">
        
        <!-- Header -->
        <div class="about-hero">
            <span class="badge">Who We Are</span>
            <h1>Simplifying Room Rentals</h1>
            <p>Rentstay connects students, working professionals, and property owners on a transparent, broker-free platform.</p>
        </div>

        <!-- 3 Feature Pillars -->
        <div class="features-grid">
            <div class="feature-card">
                <div class="feature-icon"><i class="fa-solid fa-handshake"></i></div>
                <h3>Zero Brokerage</h3>
                <p>Connect directly with property owners and landlords without paying extra commission fees.</p>
            </div>

            <div class="feature-card">
                <div class="feature-icon"><i class="fa-solid fa-shield-halved"></i></div>
                <h3>Verified Listings</h3>
                <p>Every listed room and PG is reviewed with accurate photographs, real rents, and clear amenities.</p>
            </div>

            <div class="feature-card">
                <div class="feature-icon"><i class="fa-solid fa-bolt"></i></div>
                <h3>Instant Requests</h3>
                <p>Send direct stay requests in minutes and track owner approvals right from your user dashboard.</p>
            </div>
        </div>

        <!-- Mission & Vision -->
        <div class="mission-vision-box">
            <div class="mv-item">
                <h2><i class="fa-solid fa-bullseye"></i> Our Mission</h2>
                <p>To eliminate the hassle and hidden costs of finding rental accommodation in cities by offering direct owner communication and verified room details in one unified platform.</p>
            </div>

            <div class="mv-item">
                <h2><i class="fa-solid fa-eye"></i> Our Vision</h2>
                <p>To become the most dependable and tenant-friendly rental ecosystem, ensuring everyone finds a clean, safe, and affordable place to stay without stress.</p>
            </div>
        </div>

        <!-- Platform Stats -->
        <div class="stats-grid">
            <div class="stat-item">
                <h3>12+</h3>
                <p>Happy Tenants</p>
            </div>
            <div class="stat-item">
                <h3>4+</h3>
                <p>Verified Rooms</p>
            </div>
            <div class="stat-item">
                <h3>0%</h3>
                <p>Brokerage Fee</p>
            </div>
            <div class="stat-item">
                <h3>24/7</h3>
                <p>Customer Support</p>
            </div>
        </div>

    </div>
</asp:Content>
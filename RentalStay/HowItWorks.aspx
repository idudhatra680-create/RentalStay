<%@ Page Title="How It Works" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="HowItWorks.aspx.cs" Inherits="RentalStay.HowItWorks" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .hiw-container {
            max-width: 1140px;
            margin: 40px auto 80px auto;
            padding: 0 20px;
            box-sizing: border-box;
        }

        /* Hero Header */
        .hiw-header {
            text-align: center;
            margin-bottom: 50px;
        }

        .hiw-header span.badge {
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

        .hiw-header h1 {
            font-size: 36px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 12px;
            line-height: 1.2;
        }

        .hiw-header p {
            font-size: 15px;
            color: #64748b;
            max-width: 600px;
            margin: 0 auto;
            line-height: 1.6;
        }

        /* Section Layout */
        .section-title {
            text-align: center;
            font-size: 22px;
            font-weight: 800;
            color: #0f172a;
            margin: 50px 0 30px 0;
        }

        /* Step Cards Grid */
        .steps-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
            position: relative;
        }

        .step-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 20px;
            padding: 30px 22px;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.02);
            position: relative;
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .step-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.06);
        }

        .step-num {
            position: absolute;
            top: -14px;
            left: 50%;
            transform: translateX(-50%);
            width: 28px;
            height: 28px;
            background: #196f3d;
            color: #ffffff;
            font-size: 12px;
            font-weight: 800;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 3px solid #ffffff;
        }

        .step-icon-box {
            width: 58px;
            height: 58px;
            margin: 10px auto 18px auto;
            border-radius: 16px;
            background: #f1f5f9;
            color: #196f3d;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
        }

        .step-card h3 {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 8px;
        }

        .step-card p {
            font-size: 12px;
            color: #64748b;
            line-height: 1.6;
            margin: 0;
        }

        /* Owner vs Tenant Dual Box */
        .roles-split-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 28px;
            margin-top: 50px;
        }

        .role-box {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 20px;
            padding: 32px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.02);
        }

        .role-box-header {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 20px;
        }

        .role-icon-box {
            width: 46px;
            height: 46px;
            background: #eafaf1;
            color: #196f3d;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
        }

        .role-box-header h3 {
            font-size: 18px;
            font-weight: 700;
            color: #0f172a;
            margin: 0;
        }

        .feature-bullets {
            list-style: none;
            padding: 0;
            margin: 0 0 24px 0;
            display: flex;
            flex-direction: column;
            gap: 12px;
        }

        .feature-bullets li {
            font-size: 13px;
            color: #475569;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .feature-bullets li i {
            color: #10b981;
            font-size: 14px;
        }

        .btn-action-pill {
            display: inline-block;
            background: var(--primary, #196f3d);
            color: #ffffff;
            text-decoration: none;
            padding: 10px 22px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            transition: background 0.2s;
        }

        .btn-action-pill:hover {
            background: #145a32;
        }

        /* FAQ Section */
        .faq-section {
            margin-top: 60px;
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 20px;
            padding: 36px;
        }

        .faq-item {
            padding: 16px 0;
            border-bottom: 1px solid #f1f5f9;
        }

        .faq-item:last-child {
            border-bottom: none;
            padding-bottom: 0;
        }

        .faq-question {
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 6px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .faq-question i {
            color: #196f3d;
            font-size: 14px;
        }

        .faq-answer {
            font-size: 13px;
            color: #64748b;
            line-height: 1.6;
            margin: 0;
            padding-left: 22px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="hiw-container">
        
        <!-- Header -->
        <div class="hiw-header">
            <h1>How RentalStay Works</h1>
            <p>From finding verified rooms to connecting directly with owners, we make renting rooms and PGs effortless and transparent.</p>
        </div>

        <!-- 4 Step Process for Room Seekers -->
        <h2 class="section-title">4 Simple Steps to Your New Stay</h2>

        <div class="steps-grid">
            
            <div class="step-card">
                <div class="step-num">1</div>
                <div class="step-icon-box"><i class="fa-solid fa-magnifying-glass"></i></div>
                <h3>Search &amp; Filter</h3>
                <p>Browse rooms by location, budget, and amenities like Wi-Fi, AC, and parking.</p>
            </div>

            <div class="step-card">
                <div class="step-num">2</div>
                <div class="step-icon-box"><i class="fa-solid fa-eye"></i></div>
                <h3>Check Details</h3>
                <p>Review actual photos, rent breakdown, specifications, and owner profile information.</p>
            </div>

            <div class="step-card">
                <div class="step-num">3</div>
                <div class="step-icon-box"><i class="fa-solid fa-paper-plane"></i></div>
                <h3>Send Request</h3>
                <p>Submit your preferred move-in date and duration without paying any upfront deposit.</p>
            </div>

            <div class="step-card">
                <div class="step-num">4</div>
                <div class="step-icon-box"><i class="fa-solid fa-house-chimney-user"></i></div>
                <h3>Move In</h3>
                <p>Track request status in 'My Bookings', connect with the owner, and shift into your room.</p>
            </div>

        </div>

        <!-- Roles Dual Section -->
        <div class="roles-split-grid">
            
            <!-- For Tenants -->
            <div class="role-box">
                <div class="role-box-header">
                    <div class="role-icon-box"><i class="fa-solid fa-user"></i></div>
                    <h3>For Tenants</h3>
                </div>
                <ul class="feature-bullets">
                    <li><i class="fa-solid fa-check"></i> Zero brokerage fees on all room bookings</li>
                    <li><i class="fa-solid fa-check"></i> Real photos and verified landlord details</li>
                    <li><i class="fa-solid fa-check"></i> Live booking request tracking in your dashboard</li>
                    <li><i class="fa-solid fa-check"></i> Direct owner chat and visit scheduling</li>
                </ul>
                <a href='<%= ResolveUrl("~/RoomListing.aspx") %>' class="btn-action-pill">Browse Available Rooms &rarr;</a>
            </div>

            <!-- For Owners -->
            <div class="role-box">
                <div class="role-box-header">
                    <div class="role-icon-box"><i class="fa-solid fa-house-circle-check"></i></div>
                    <h3>For Property Owners</h3>
                </div>
                <ul class="feature-bullets">
                    <li><i class="fa-solid fa-check"></i> List single rooms, studio apartments, or PGs in minutes</li>
                    <li><i class="fa-solid fa-check"></i> Review tenant employment and profile details</li>
                    <li><i class="fa-solid fa-check"></i> Approve or reject booking requests with 1-click</li>
                    <li><i class="fa-solid fa-check"></i> Instant notification when a tenant requests a room</li>
                </ul>
                <a href='<%= ResolveUrl("~/Login.aspx") %>' class="btn-action-pill">Owner Portal Login &rarr;</a>
            </div>

        </div>

        <!-- FAQs -->
        <div class="faq-section">
            <h2 style="font-size: 20px; font-weight: 800; color: #0f172a; margin-bottom: 20px;">Frequently Asked Questions</h2>

            <div class="faq-item">
                <div class="faq-question"><i class="fa-regular fa-circle-question"></i> Is there any commission or brokerage fee?</div>
                <p class="faq-answer">No, RentalStay charges zero brokerage fees. You connect directly with the room owner.</p>
            </div>

            <div class="faq-item">
                <div class="faq-question"><i class="fa-regular fa-circle-question"></i> Do I have to pay online to send a booking request?</div>
                <p class="faq-answer">No online payment is needed to send a request. You only discuss rent and security deposits with the owner after request approval.</p>
            </div>

            <div class="faq-item">
                <div class="faq-question"><i class="fa-regular fa-circle-question"></i> Where can I see the status of my sent requests?</div>
                <p class="faq-answer">You can track your requests (Pending, Approved, or Rejected) anytime from the <b>'My Bookings'</b> page in your account.</p>
            </div>
        </div>

    </div>
</asp:Content>
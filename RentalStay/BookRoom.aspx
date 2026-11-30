<%@ Page Title="Book Room" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="BookRoom.aspx.cs" Inherits="RentalStay.BookRoom" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .booking-container {
            max-width: 1050px;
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

        .booking-grid {
            display: grid;
            grid-template-columns: 1.4fr 1fr;
            gap: 28px;
            align-items: start;
        }

        .form-card, .summary-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 18px;
            padding: 28px 32px;
            box-shadow: 0 4px 18px rgba(0, 0, 0, 0.03);
        }

        .form-card h1 {
            font-size: 22px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .form-card p.subtitle {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 24px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 18px;
        }

        .form-group label {
            font-size: 13px;
            font-weight: 700;
            color: #334155;
        }

        .form-control {
            width: 100%;
            padding: 11px 14px;
            border: 1px solid #cbd5e1;
            border-radius: 10px;
            font-size: 14px;
            color: #0f172a;
            background: #ffffff;
            outline: none;
            transition: border-color 0.2s;
        }

        .form-control:focus {
            border-color: var(--primary, #196f3d);
        }

        .form-control[readonly] {
            background-color: #f8fafc;
            color: #64748b;
        }

        .form-row-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .validator-msg {
            color: #ef4444;
            font-size: 12px;
            font-weight: 600;
        }

        .btn-submit-booking {
            width: 100%;
            padding: 13px 20px;
            background: var(--primary, #196f3d);
            color: #ffffff;
            border: none;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            margin-top: 8px;
            transition: background 0.2s;
        }

        .btn-submit-booking:hover {
            background: var(--primary-dark, #145a32);
        }

        /* Summary Card */
        .summary-room-box {
            display: flex;
            gap: 14px;
            align-items: center;
            padding-bottom: 18px;
            border-bottom: 1px solid #f1f5f9;
            margin-bottom: 18px;
        }

        .summary-room-box img {
            width: 84px;
            height: 70px;
            border-radius: 10px;
            object-fit: cover;
        }

        .summary-room-title {
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .summary-room-loc {
            font-size: 12px;
            color: #64748b;
        }

        .price-row {
            display: flex;
            justify-content: space-between;
            font-size: 14px;
            color: #475569;
            margin-bottom: 12px;
        }

        .price-row.total {
            padding-top: 14px;
            border-top: 1px solid #e2e8f0;
            font-size: 16px;
            font-weight: 800;
            color: #0f172a;
        }

        .price-row.total span:last-child {
            color: var(--primary, #196f3d);
        }

        .alert-box {
            padding: 12px 16px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 18px;
        }

        .alert-danger {
            background: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }

        @media (max-width: 850px) {
            .booking-grid { grid-template-columns: 1fr; }
            .form-row-2 { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="booking-container">
        <asp:HyperLink ID="lnkBackDetails" runat="server" CssClass="back-link">
            <i class="fa-solid fa-arrow-left"></i> Back to Room Details
        </asp:HyperLink>

        <div class="booking-grid">
            <!-- Left Booking Form -->
            <div class="form-card">
                <h1>Request Room Booking</h1>
                <p class="subtitle">Complete your stay details below to send a booking request to the property owner.</p>

                <asp:Panel ID="pnlError" runat="server" Visible="false" CssClass="alert-box alert-danger">
                    <asp:Label ID="lblError" runat="server"></asp:Label>
                </asp:Panel>

                <div class="form-row-2">
                    <div class="form-group">
                        <label>Tenant Name</label>
                        <asp:TextBox ID="txtTenantName" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Contact Phone</label>
                        <asp:TextBox ID="txtTenantPhone" runat="server" CssClass="form-control" placeholder="Enter mobile number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtTenantPhone"
                            ErrorMessage="Phone number is required." CssClass="validator-msg" Display="Dynamic" ValidationGroup="vgBook"></asp:RequiredFieldValidator>
                    </div>
                </div>

                <div class="form-row-2">
                    <div class="form-group">
                        <label>Move-In (Check-In) Date</label>
                        <asp:TextBox ID="txtCheckInDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvDate" runat="server" ControlToValidate="txtCheckInDate"
                            ErrorMessage="Please select a move-in date." CssClass="validator-msg" Display="Dynamic" ValidationGroup="vgBook"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Stay Duration (Months)</label>
                        <asp:DropDownList ID="ddlDuration" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlDuration_SelectedIndexChanged">
                            <asp:ListItem Text="1 Month" Value="1"></asp:ListItem>
                            <asp:ListItem Text="3 Months" Value="3"></asp:ListItem>
                            <asp:ListItem Text="6 Months" Value="6" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="12 Months (1 Year)" Value="12"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-group">
                    <label>Message to Owner (Optional)</label>
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"
                        placeholder="Mention your occupation, preferred move-in time, or any questions..."></asp:TextBox>
                </div>

                <asp:Button ID="btnConfirmBooking" runat="server" Text="Submit Booking Request" CssClass="btn-submit-booking"
                    ValidationGroup="vgBook" OnClick="btnConfirmBooking_Click" />
            </div>

            <!-- Right Price Summary -->
            <div class="summary-card">
                <div class="summary-room-box">
                    <asp:Image ID="imgRoomThumb" runat="server" ImageUrl="~/Images/default-room.jpg" AlternateText="Room" />
                    <div>
                        <div class="summary-room-title"><asp:Label ID="lblRoomTitle" runat="server" Text="Room Title"></asp:Label></div>
                        <div class="summary-room-loc"><asp:Label ID="lblRoomLocation" runat="server" Text="City"></asp:Label></div>
                    </div>
                </div>

                <div class="price-row">
                    <span>Monthly Rent</span>
                    <span>₹<asp:Label ID="lblMonthlyRent" runat="server" Text="0"></asp:Label></span>
                </div>

                <div class="price-row">
                    <span>Selected Duration</span>
                    <span><asp:Label ID="lblMonthsCount" runat="server" Text="6"></asp:Label> Month(s)</span>
                </div>

                <div class="price-row">
                    <span>Refundable Security Deposit</span>
                    <span>₹<asp:Label ID="lblSecurityDeposit" runat="server" Text="0"></asp:Label></span>
                </div>

                <div class="price-row total">
                    <span>First Payment Payable</span>
                    <span>₹<asp:Label ID="lblTotalPayable" runat="server" Text="0"></asp:Label></span>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="RentalStay.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .contact-container {
            max-width: 1100px;
            margin: 36px auto 70px auto;
            padding: 0 20px;
            box-sizing: border-box;
        }

        .contact-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .contact-header h1 {
            font-size: 32px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 8px;
        }

        .contact-header p {
            font-size: 14px;
            color: #64748b;
            max-width: 520px;
            margin: 0 auto;
        }

        /* Two-Column Grid Layout */
        .contact-layout {
            display: grid;
            grid-template-columns: 1.4fr 1fr;
            gap: 36px;
            align-items: start;
        }

        /* Left Side: Form Card */
        .contact-form-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 20px;
            padding: 32px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.02);
            box-sizing: border-box;
        }

        .form-title {
            font-size: 18px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .form-subtitle {
            font-size: 12px;
            color: #64748b;
            margin-bottom: 24px;
        }

        .form-row-2col {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
            margin-bottom: 16px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 16px;
        }

        .form-group label {
            font-size: 12px;
            font-weight: 600;
            color: #334155;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .form-group label i {
            color: #94a3b8;
            font-size: 13px;
        }

        .form-input-custom {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 8px;
            font-size: 13px;
            color: #1e293b;
            outline: none;
            background: #ffffff;
            box-sizing: border-box;
            transition: border-color 0.2s;
        }

        .form-input-custom:focus {
            border-color: var(--primary, #196f3d);
        }

        textarea.form-input-custom {
            resize: vertical;
            min-height: 100px;
        }

        .error-msg {
            color: #ef4444;
            font-size: 11px;
            margin-top: 2px;
            display: block;
        }

        .btn-send-message {
            width: 100%;
            background-color: var(--primary, #196f3d);
            color: #ffffff;
            border: none;
            padding: 12px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
            margin-top: 6px;
        }

        .btn-send-message:hover {
            background-color: #145a32;
        }

        /* Right Side: Contact Info Sidebar */
        .info-sidebar {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .info-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            box-sizing: border-box;
        }

        .info-card h3 {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 18px;
        }

        .info-list {
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .info-item {
            display: flex;
            align-items: flex-start;
            gap: 14px;
        }

        .info-icon {
            width: 38px;
            height: 38px;
            background: #eafaf1;
            color: #196f3d;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 16px;
            flex-shrink: 0;
        }

        .info-content h4 {
            font-size: 13px;
            font-weight: 700;
            color: #1e293b;
            margin: 0 0 2px 0;
        }

        .info-content p {
            font-size: 12px;
            color: #64748b;
            margin: 0;
            line-height: 1.4;
        }

        .faq-help-box {
            background: #f8fafc;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 16px;
            padding: 20px;
        }

        .faq-help-box h4 {
            font-size: 14px;
            font-weight: 700;
            color: #0f172a;
            margin: 0 0 6px 0;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .faq-help-box p {
            font-size: 12px;
            color: #64748b;
            margin: 0;
            line-height: 1.5;
        }

        .alert-msg-box {
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
            box-sizing: border-box;
        }

        .alert-msg-success {
            background-color: #f0fdf4;
            color: #166534;
            border: 1px solid #bbf7d0;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="contact-container">
        
        <!-- Header -->
        <div class="contact-header">
            <h1>Get In Touch With Us</h1>
            <p>Have questions about rooms, bookings, or owner listings? Send us a message and our support team will assist you.</p>
        </div>

        <div class="contact-layout">
            
            <!-- Left Side: Form -->
            <div class="contact-form-card">
                <div class="form-title">Send Us a Message</div>
                <div class="form-subtitle">Fill in your inquiry details below.</div>

                <asp:Panel ID="pnlMsg" runat="server" Visible="false" CssClass="alert-msg-box alert-msg-success">
                    <i class="fa-solid fa-circle-check"></i>
                    <asp:Label ID="lblMsgText" runat="server"></asp:Label>
                </asp:Panel>

                <div class="form-row-2col">
                    <div class="form-group">
                        <label><i class="fa-regular fa-user"></i> Your Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-input-custom" placeholder="Sarah Johnson"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                            ErrorMessage="Name is required" CssClass="error-msg" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label><i class="fa-regular fa-envelope"></i> Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-input-custom" placeholder="sarah@example.com"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                            ErrorMessage="Email is required" CssClass="error-msg" Display="Dynamic" />
                    </div>
                </div>

                <div class="form-row-2col">
                    <div class="form-group">
                        <label><i class="fa-solid fa-phone"></i> Phone Number</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-input-custom" placeholder="9876543210"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone"
                            ErrorMessage="Phone number is required" CssClass="error-msg" Display="Dynamic" />
                    </div>

                    <div class="form-group">
                        <label><i class="fa-solid fa-tag"></i> Inquiry Subject</label>
                        <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-input-custom">
                            <asp:ListItem Text="General Inquiry" Value="General"></asp:ListItem>
                            <asp:ListItem Text="Booking Issue" Value="Booking"></asp:ListItem>
                            <asp:ListItem Text="Owner Listing Verification" Value="Verification"></asp:ListItem>
                            <asp:ListItem Text="Account & Login" Value="Account"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-group">
                    <label><i class="fa-regular fa-message"></i> Message</label>
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" CssClass="form-input-custom" placeholder="Write your query or question here..."></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtMessage"
                        ErrorMessage="Message cannot be empty" CssClass="error-msg" Display="Dynamic" />
                </div>

                <asp:Button ID="btnSendMessage" runat="server" Text="Send Message" CssClass="btn-send-message" OnClick="btnSendMessage_Click" />
            </div>

            <!-- Right Side: Sidebar Info -->
            <div class="info-sidebar">
                <div class="info-card">
                    <h3>Contact Information</h3>
                    <div class="info-list">
                        <div class="info-item">
                            <div class="info-icon"><i class="fa-solid fa-location-dot"></i></div>
                            <div class="info-content">
                                <h4>Head Office</h4>
                                <p>123, 4th Block, Koramangala,<br />Bangalore, Karnataka 560034</p>
                            </div>
                        </div>

                        <div class="info-item">
                            <div class="info-icon"><i class="fa-solid fa-phone"></i></div>
                            <div class="info-content">
                                <h4>Phone Support</h4>
                                <p>+91 (080) 2345-6789<br />Mon - Sat: 9:00 AM - 7:00 PM</p>
                            </div>
                        </div>

                        <div class="info-item">
                            <div class="info-icon"><i class="fa-regular fa-envelope"></i></div>
                            <div class="info-content">
                                <h4>Email Us</h4>
                                <p>support@rentalstay.com<br />help@rentalstay.com</p>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="faq-help-box">
                    <h4><i class="fa-solid fa-circle-question" style="color: #196f3d;"></i> Quick Help</h4>
                    <p>Have an urgent room verification inquiry? Contact your property owner directly via the room details card.</p>
                </div>
            </div>

        </div>
    </div>
</asp:Content>
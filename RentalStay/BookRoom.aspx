<%@ Page Title="Book This Room" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="BookRoom.aspx.cs" Inherits="RentalStay.BookRoom" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .book-container {
            max-width: 1200px;
            margin: 24px auto 60px auto;
            padding: 0 20px;
        }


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

        .book-layout {
            display: grid;
            grid-template-columns: 1.7fr 1fr;
            gap: 36px;
            align-items: start;
        }

        .book-form-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 32px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.02);
        }

        .form-heading-group h2 {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 6px;
        }

        .form-heading-group p {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 26px;
        }

        .form-sub-title {
            font-size: 15px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 18px;
        }

        .form-row-2col {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 18px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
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

        .form-control-custom {
            width: 100%;
            padding: 10px 14px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            color: #1e293b;
            outline: none;
            background: #ffffff;
            transition: border-color 0.2s;
        }

        .form-control-custom:focus {
            border-color: var(--primary);
        }

        textarea.form-control-custom {
            resize: vertical;
            min-height: 80px;
        }

        .error-text {
            color: #ef4444;
            font-size: 11px;
            font-weight: 500;
            margin-top: 2px;
        }

        .notes-box {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            border-radius: 12px;
            padding: 16px 20px;
            margin-top: 22px;
            margin-bottom: 24px;
        }

        .notes-box h4 {
            font-size: 13px;
            font-weight: 700;
            color: #166534;
            margin-bottom: 6px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .notes-box ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .notes-box ul li {
            font-size: 12px;
            color: #15803d;
            margin-bottom: 4px;
        }

        .btn-submit-booking {
            width: 100%;
            background-color: var(--primary);
            color: #ffffff;
            border: none;
            padding: 14px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: background 0.2s;
        }

        .btn-submit-booking:hover {
            background-color: var(--primary-dark);
        }

        .security-badge {
            text-align: center;
            font-size: 11px;
            color: #94a3b8;
            margin-top: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
        }

        .summary-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 24px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.02);
            margin-bottom: 20px;
        }

        .summary-card h3 {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 16px;
        }

        .summary-img-box {
            position: relative;
            width: 100%;
            height: 180px;
            border-radius: 14px;
            overflow: hidden;
            margin-bottom: 16px;
        }

        .summary-img-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .badge-avail-pill {
            position: absolute;
            top: 12px;
            right: 12px;
            background: #196f3d;
            color: #ffffff;
            font-size: 10px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 12px;
        }

        .summary-room-title {
            font-size: 17px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .summary-room-loc {
            font-size: 12px;
            color: #64748b;
            display: flex;
            align-items: center;
            gap: 5px;
            margin-bottom: 14px;
        }

        .summary-price-row {
            display: flex;
            align-items: baseline;
            gap: 6px;
            margin-bottom: 14px;
            padding-bottom: 12px;
            border-bottom: 1px solid #f1f5f9;
        }

        .summary-price-row .val {
            font-size: 22px;
            font-weight: 800;
            color: #0f172a;
        }

        .summary-price-row .period {
            font-size: 12px;
            color: #64748b;
        }

        .tag-maint-inc {
            margin-left: auto;
            font-size: 10px;
            background: #f1f5f9;
            color: #475569;
            padding: 3px 8px;
            border-radius: 6px;
        }

        .summary-specs {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            font-size: 12px;
            color: #475569;
            font-weight: 600;
        }

        .summary-specs span {
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .summary-specs i {
            color: #94a3b8;
            font-size: 12px;
        }

        .owner-summary-box {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 22px;
            margin-bottom: 20px;
        }

        .owner-summary-box h3 {
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 14px;
        }

        .owner-row {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 14px;
        }

        .owner-row img {
            width: 44px;
            height: 44px;
            border-radius: 50%;
            object-fit: cover;
        }

        .owner-title h4 {
            font-size: 13px;
            font-weight: 700;
            color: #1e293b;
        }

        .owner-title p {
            font-size: 11px;
            color: #94a3b8;
        }

        .owner-contacts {
            display: flex;
            flex-direction: column;
            gap: 8px;
            font-size: 12px;
            color: #475569;
            padding-top: 12px;
            border-top: 1px solid #f1f5f9;
        }

        .owner-contacts div {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .owner-contacts i {
            color: #94a3b8;
            width: 14px;
        }

        .help-box {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            border-radius: 16px;
            padding: 18px;
        }

        .help-box h4 {
            font-size: 13px;
            font-weight: 700;
            color: #166534;
            display: flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 4px;
        }

        .help-box p {
            font-size: 11px;
            color: #15803d;
            margin-bottom: 10px;
        }

        .help-box a {
            font-size: 12px;
            font-weight: 700;
            color: #166534;
            text-decoration: none;
        }

        .help-box a:hover {
            text-decoration: underline;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="book-container">
        
        <nav class="breadcrumb-nav">
            <a href="UserDashboard.aspx">Home</a>
            <i class="fa-solid fa-chevron-right" style="font-size: 10px;"></i>
            <asp:HyperLink ID="lnkBackToRoom" runat="server">Room Details</asp:HyperLink>
            <i class="fa-solid fa-chevron-right" style="font-size: 10px;"></i>
            <span class="current">Booking Request</span>
        </nav>

        <div class="book-layout">
            
            <div class="book-form-card">
                <div class="form-heading-group">
                    <h2>Book This Room</h2>
                    <p>Fill in the details below to send a booking request to the owner.</p>
                </div>

                <div class="form-sub-title">Your Details</div>

                <div class="form-row-2col">
                    <div class="form-group">
                        <label><i class="fa-regular fa-user"></i> Full Name</label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control-custom" placeholder="Sarah Johnson"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvFullName" runat="server" 
                            ControlToValidate="txtFullName" 
                            ErrorMessage="Full Name is required" 
                            CssClass="error-text" Display="Dynamic">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label><i class="fa-regular fa-envelope"></i> Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control-custom" placeholder="sarah.johnson@example.com"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                            ControlToValidate="txtEmail" 
                            ErrorMessage="Email is required" 
                            CssClass="error-text" Display="Dynamic">
                        </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                            ControlToValidate="txtEmail" 
                            ValidationExpression="^([\w\.\-]+)@([\w\-]+)((\.(\w){2,3})+)$" 
                            ErrorMessage="Enter a valid email address" 
                            CssClass="error-text" Display="Dynamic">
                        </asp:RegularExpressionValidator>
                    </div>
                </div>

                <div class="form-row-2col">
                    <div class="form-group">
                        <label><i class="fa-solid fa-phone"></i> Phone Number</label>
                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control-custom" placeholder="9876543210"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" 
                            ControlToValidate="txtPhone" 
                            ErrorMessage="Phone number is required" 
                            CssClass="error-text" Display="Dynamic">
                        </asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revPhone" runat="server" 
                            ControlToValidate="txtPhone" 
                            ValidationExpression="^[0-9]{10}$" 
                            ErrorMessage="Enter a valid 10-digit mobile number" 
                            CssClass="error-text" Display="Dynamic">
                        </asp:RegularExpressionValidator>
                    </div>

                    <div class="form-group">
                        <label><i class="fa-solid fa-briefcase"></i> Occupation</label>
                        <asp:TextBox ID="txtOccupation" runat="server" CssClass="form-control-custom" placeholder="Software Developer"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvOccupation" runat="server" 
                            ControlToValidate="txtOccupation" 
                            ErrorMessage="Occupation is required" 
                            CssClass="error-text" Display="Dynamic">
                        </asp:RequiredFieldValidator>
                    </div>
                </div>

                <div class="form-row-2col">
                    <div class="form-group">
                        <label><i class="fa-regular fa-calendar"></i> Move-in Date</label>
                        <asp:TextBox ID="txtMoveInDate" runat="server" TextMode="Date" CssClass="form-control-custom"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvMoveInDate" runat="server" 
                            ControlToValidate="txtMoveInDate" 
                            ErrorMessage="Move-in date is required" 
                            CssClass="error-text" Display="Dynamic">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label><i class="fa-regular fa-clock"></i> Preferred Duration</label>
                        <asp:DropDownList ID="ddlDuration" runat="server" CssClass="form-control-custom">
                            <asp:ListItem Text="3 Months" Value="3 Months"></asp:ListItem>
                            <asp:ListItem Text="6 Months" Value="6 Months" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="11 Months" Value="11 Months"></asp:ListItem>
                            <asp:ListItem Text="1 Year+" Value="1 Year+"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-row-2col">
                    <div class="form-group">
                        <label><i class="fa-solid fa-user-group"></i> Number of Occupants</label>
                        <asp:TextBox ID="txtOccupants" runat="server" TextMode="Number" Text="1" CssClass="form-control-custom"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvOccupants" runat="server" 
                            ControlToValidate="txtOccupants" 
                            ErrorMessage="Number of occupants is required" 
                            CssClass="error-text" Display="Dynamic">
                        </asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label><i class="fa-solid fa-paw"></i> Any Pets?</label>
                        <asp:DropDownList ID="ddlPets" runat="server" CssClass="form-control-custom">
                            <asp:ListItem Text="No" Value="No" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Yes (Cat/Dog)" Value="Yes"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-group" style="margin-bottom: 18px;">
                    <label><i class="fa-regular fa-message"></i> Message to Owner (Optional)</label>
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" CssClass="form-control-custom" placeholder="I am interested in renting this room. Please contact me for more details."></asp:TextBox>
                </div>

                <div class="notes-box">
                    <h4><i class="fa-solid fa-circle-info"></i> Important Notes</h4>
                    <ul>
                        <li>• Your booking request will be sent to the room owner.</li>
                        <li>• The owner will contact you if they are interested.</li>
                        <li>• No payment is required at this stage.</li>
                    </ul>
                </div>

                <asp:Button ID="btnSubmitBooking" runat="server" Text="Send Booking Request" CssClass="btn-submit-booking" OnClick="btnSubmitBooking_Click" />

                <div class="security-badge">
                    <i class="fa-solid fa-lock"></i> Your information is safe and secure with us.
                </div>
            </div>

            <aside>
                <div class="summary-card">
                    <h3>Room Summary</h3>
                    <div class="summary-img-box">
                        <asp:Image ID="imgRoomThumb" runat="server" />
                        <span class="badge-avail-pill">Available</span>
                    </div>

                    <div class="summary-room-title"><asp:Label ID="lblRoomTitle" runat="server"></asp:Label></div>
                    <div class="summary-room-loc"><i class="fa-solid fa-location-dot"></i> <asp:Label ID="lblRoomLocation" runat="server"></asp:Label></div>

                    <div class="summary-price-row">
                        <span class="val">&#8377;<asp:Label ID="lblPrice" runat="server"></asp:Label></span>
                        <span class="period">/ month</span>
                        <span class="tag-maint-inc">Inclusive of maintenance</span>
                    </div>

                    <div class="summary-specs">
                        <span><i class="fa-solid fa-bed"></i> 1 Bed</span>
                        <span><i class="fa-solid fa-bath"></i> 1 Bath</span>
                        <span><i class="fa-solid fa-vector-square"></i> 150 sq.ft</span>
                        <span><i class="fa-solid fa-stairs"></i> 2nd Floor</span>
                    </div>
                </div>

                <div class="owner-summary-box">
                    <h3>Owner Details</h3>
                    <div class="owner-row">
                        <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?auto=format&fit=crop&w=120&q=80" alt="Owner" />
                        <div class="owner-title">
                            <h4><asp:Label ID="lblOwnerName" runat="server" Text="Jensi Patel"></asp:Label> <i class="fa-solid fa-circle-check" style="color: #10b981;"></i></h4>
                            <p>Verified Owner • Member since 2022</p>
                        </div>
                    </div>
                    <div class="owner-contacts">
                        <div><i class="fa-solid fa-phone"></i> <asp:Label ID="lblOwnerPhone" runat="server" Text="+91 98765 43210"></asp:Label></div>
                        <div><i class="fa-regular fa-envelope"></i> <asp:Label ID="lblOwnerEmail" runat="server" Text="jensi.patel@gmail.com"></asp:Label></div>
                    </div>
                </div>

                <div class="help-box">
                    <h4><i class="fa-solid fa-headset"></i> Need Help?</h4>
                    <p>If you face any issues while booking, contact our support team.</p>
                    <a href="Contact.aspx">Contact Support &rarr;</a>
                </div>
            </aside>

        </div>
    </div>
</asp:Content>
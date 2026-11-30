<%@ Page Title="My Bookings" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="MyBookings.aspx.cs" Inherits="RentalStay.MyBookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .bookings-container {
            max-width: 1140px;
            margin: 36px auto 60px auto;
            padding: 0 20px;
        }

        .page-header-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 16px;
            margin-bottom: 24px;
        }

        .page-header-row h1 {
            font-size: 26px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .page-header-row p {
            font-size: 14px;
            color: #64748b;
        }

        .status-filter-select {
            padding: 10px 16px;
            border: 1px solid #cbd5e1;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            color: #0f172a;
            background: #ffffff;
            outline: none;
            cursor: pointer;
        }

        .status-filter-select:focus {
            border-color: var(--primary, #196f3d);
        }

        .alert-banner {
            padding: 12px 18px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 20px;
            background: #eafaf1;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        .booking-list {
            display: flex;
            flex-direction: column;
            gap: 18px;
        }

        .booking-card {
            background: #ffffff;
            border: 1px solid var(--border, #e2e8f0);
            border-radius: 16px;
            padding: 20px 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .booking-left {
            display: flex;
            align-items: center;
            gap: 18px;
        }

        .booking-thumb {
            width: 110px;
            height: 85px;
            border-radius: 12px;
            object-fit: cover;
            flex-shrink: 0;
        }

        .booking-title {
            font-size: 17px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .booking-loc {
            font-size: 13px;
            color: #64748b;
            margin-bottom: 8px;
        }

        .booking-meta {
            display: flex;
            flex-wrap: wrap;
            gap: 16px;
            font-size: 12px;
            font-weight: 600;
            color: #475569;
        }

        .booking-right {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            gap: 10px;
            flex-shrink: 0;
        }

        .booking-rent {
            font-size: 18px;
            font-weight: 800;
            color: var(--primary, #196f3d);
        }

        .badge {
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            display: inline-block;
        }

        .badge-approved { background: #dcfce7; color: #166534; }
        .badge-pending { background: #fef3c7; color: #92400e; }
        .badge-rejected { background: #fee2e2; color: #991b1b; }

        .btn-cancel-booking {
            padding: 7px 14px;
            background: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer;
            transition: background 0.2s, color 0.2s;
        }

        .btn-cancel-booking:hover {
            background: #dc2626;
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

        @media (max-width: 768px) {
            .booking-card {
                flex-direction: column;
                align-items: flex-start;
            }
            .booking-right {
                width: 100%;
                flex-direction: row;
                align-items: center;
                justify-content: space-between;
                padding-top: 12px;
                border-top: 1px solid #f1f5f9;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="bookings-container">
        <div class="page-header-row">
            <div>
                <h1>My Bookings</h1>
                <p>View and manage all your rental stay requests and confirmed properties.</p>
            </div>

            <asp:DropDownList ID="ddlStatusFilter" runat="server" CssClass="status-filter-select" AutoPostBack="true" OnSelectedIndexChanged="ddlStatusFilter_SelectedIndexChanged">
                <asp:ListItem Text="All Statuses" Value="All"></asp:ListItem>
                <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                <asp:ListItem Text="Approved" Value="Approved"></asp:ListItem>
                <asp:ListItem Text="Rejected" Value="Rejected"></asp:ListItem>
                <asp:ListItem Text="Cancelled" Value="Cancelled"></asp:ListItem>
            </asp:DropDownList>
        </div>

        <asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert-banner">
            <asp:Label ID="lblAlert" runat="server"></asp:Label>
        </asp:Panel>

        <div class="booking-list">
            <asp:Repeater ID="rptBookings" runat="server" OnItemCommand="rptBookings_ItemCommand">
                <ItemTemplate>
                    <div class="booking-card">
                        <div class="booking-left">
                            <img src='<%# ResolveUrl(string.IsNullOrEmpty(Eval("ImageUrl")?.ToString()) ? "~/Images/default-room.jpg" : Eval("ImageUrl").ToString()) %>' class="booking-thumb" alt="Room" />
                            <div>
                                <div class="booking-title"><%# Eval("Title") %></div>
                                <div class="booking-loc">
                                    <i class="fa-solid fa-location-dot" style="color: #196f3d; margin-right: 4px;"></i>
                                    <%# Eval("Address") %>, <%# Eval("City") %>
                                </div>
                                <div class="booking-meta">
                                    <span><i class="fa-regular fa-calendar" style="margin-right: 4px;"></i> Move-In: <%# Eval("CheckInDate", "{0:dd MMM yyyy}") %></span>
                                    <span><i class="fa-regular fa-clock" style="margin-right: 4px;"></i> Duration: <%# Eval("DurationMonths") %> Month(s)</span>
                                    <span><i class="fa-regular fa-user" style="margin-right: 4px;"></i> Owner: <%# Eval("OwnerName") %></span>
                                </div>
                            </div>
                        </div>

                        <div class="booking-right">
                            <div class="booking-rent">₹<%# Eval("TotalAmount", "{0:N0}") %> <span style="font-size: 12px; font-weight: 500; color: #64748b;">/ mo</span></div>
                            <span class='badge <%# GetStatusBadgeClass(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                            <asp:LinkButton ID="btnCancel" runat="server" CssClass="btn-cancel-booking"
                                CommandName="CancelBooking" CommandArgument='<%# Eval("BookingId") %>'
                                Visible='<%# Eval("Status").ToString().Equals("Pending", StringComparison.OrdinalIgnoreCase) %>'
                                OnClientClick="return confirm('Are you sure you want to cancel this booking request?');">
                                Cancel Request
                            </asp:LinkButton>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <asp:Panel ID="pnlEmpty" runat="server" Visible="false" CssClass="empty-state-box">
            <i class="fa-regular fa-calendar-xmark" style="font-size: 34px; color: #94a3b8; margin-bottom: 12px;"></i>
            <h3 style="font-size: 18px; color: #0f172a; margin-bottom: 6px;">No Bookings Found</h3>
            <p style="font-size: 14px;">You don't have any booking records matching this filter.</p>
            <a href="RoomListing.aspx" class="btn-explore">Browse Available Rooms</a>
        </asp:Panel>
    </div>
</asp:Content>
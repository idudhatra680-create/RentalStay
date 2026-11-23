<%@ Page Title="Rental Requests" Language="C#" MasterPageFile="~/Owner/Owner.Master" AutoEventWireup="true" CodeBehind="RentalRequests.aspx.cs" Inherits="RentalStay.Owner.RentalRequests" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .requests-container {
            width: 100%;
            max-width: 100%;
            margin: 0;
            padding: 0;
        }

        .page-header-row {
            margin-bottom: 24px;
        }

        .page-header-row h1 {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .page-header-row p {
            font-size: 13px;
            color: #64748b;
        }

        /* Filter Tabs Row matching Figma */
        .filter-tabs-row {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 24px;
            flex-wrap: wrap;
        }

        .tab-pill {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 18px;
            border-radius: 24px;
            border: 1px solid var(--border);
            background: #ffffff;
            font-size: 13px;
            font-weight: 600;
            color: #475569;
            text-decoration: none;
            transition: all 0.2s;
            cursor: pointer;
        }

        .tab-pill:hover {
            border-color: #cbd5e1;
            background: #f8fafc;
        }

        .tab-pill.active {
            background-color: #eafaf1;
            color: #196f3d;
            border-color: #a7f3d0;
            font-weight: 700;
        }

        .tab-badge {
            width: 20px;
            height: 20px;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 11px;
            font-weight: 700;
            color: #ffffff;
        }

        .badge-count-all { background: #196f3d; }
        .badge-count-pending { background: #ea580c; }
        .badge-count-approved { background: #16a34a; }
        .badge-count-rejected { background: #dc2626; }

        /* Request Cards */
        .requests-list {
            display: flex;
            flex-direction: column;
            gap: 18px;
            width: 100%;
        }

        .request-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 24px 28px;
            display: grid;
            grid-template-columns: 1.2fr 1.3fr 1fr;
            align-items: center;
            gap: 24px;
            width: 100%;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            transition: box-shadow 0.2s;
        }

        .request-card:hover {
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.05);
        }

        /* Tenant Info (Left) */
        .tenant-group {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .tenant-avatar {
            width: 48px;
            height: 48px;
            min-width: 48px;
            border-radius: 50%;
            object-fit: cover;
            border: 1px solid var(--border);
        }

        .tenant-details h3 {
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 3px;
        }

        .tenant-details p {
            font-size: 12px;
            color: #64748b;
            margin-bottom: 2px;
        }

        /* Room & Date Info (Center) */
        .request-meta-grid {
            display: grid;
            grid-template-columns: 110px auto;
            row-gap: 6px;
            font-size: 12px;
        }

        .request-meta-grid .meta-label {
            color: #64748b;
        }

        .request-meta-grid .meta-value {
            color: #1e293b;
            font-weight: 600;
        }

        /* Status & Actions (Right) */
        .status-actions-group {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            gap: 8px;
        }

        .status-banner {
            width: 140px;
            text-align: center;
            padding: 6px 0;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .status-banner-pending {
            background-color: #fef3c7;
            color: #b45309;
        }

        .status-banner-approved {
            background-color: #dcfce7;
            color: #15803d;
        }

        .status-banner-rejected {
            background-color: #fee2e2;
            color: #b91c1c;
        }

        .action-button-stack {
            display: flex;
            flex-direction: column;
            gap: 8px;
            width: 140px;
        }

        .btn-request-action {
            width: 100%;
            padding: 7px 0;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 700;
            text-align: center;
            cursor: pointer;
            text-decoration: none;
            background: #ffffff;
            transition: all 0.2s;
            display: block;
        }

        .btn-approve {
            border: 1px solid #86efac;
            color: #16a34a;
        }

        .btn-approve:hover {
            background: #f0fdf4;
            border-color: #16a34a;
        }

        .btn-reject {
            border: 1px solid #fca5a5;
            color: #ef4444;
        }

        .btn-reject:hover {
            background: #fef2f2;
            border-color: #ef4444;
        }

        .btn-view-details {
            border: 1px solid #86efac;
            color: #16a34a;
        }

        .btn-view-details:hover {
            background: #f0fdf4;
            border-color: #16a34a;
        }

        .empty-requests-box {
            background: #ffffff;
            border: 1px dashed var(--border);
            border-radius: 16px;
            padding: 60px 20px;
            text-align: center;
            width: 100%;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="requests-container">
        
        <!-- Page Header -->
        <div class="page-header-row">
            <h1>Rental Requests</h1>
            <p>See requests from users for your rooms.</p>
        </div>

        <!-- Stable Filter Tabs using standard Query Strings -->
        <div class="filter-tabs-row">
            <a href='<%= ResolveUrl("~/Owner/RentalRequests.aspx?status=All") %>' class='<%= GetTabClass("All") %>'>
                <i class="fa-regular fa-calendar"></i> All Requests 
                <span class="tab-badge badge-count-all"><%= CountAll %></span>
            </a>

            <a href='<%= ResolveUrl("~/Owner/RentalRequests.aspx?status=Pending") %>' class='<%= GetTabClass("Pending") %>'>
                <i class="fa-regular fa-clock"></i> Pending 
                <span class="tab-badge badge-count-pending"><%= CountPending %></span>
            </a>

            <a href='<%= ResolveUrl("~/Owner/RentalRequests.aspx?status=Approved") %>' class='<%= GetTabClass("Approved") %>'>
                <i class="fa-regular fa-circle-check"></i> Approved 
                <span class="tab-badge badge-count-approved"><%= CountApproved %></span>
            </a>

            <a href='<%= ResolveUrl("~/Owner/RentalRequests.aspx?status=Rejected") %>' class='<%= GetTabClass("Rejected") %>'>
                <i class="fa-regular fa-circle-xmark"></i> Rejected 
                <span class="tab-badge badge-count-rejected"><%= CountRejected %></span>
            </a>
        </div>

        <!-- Empty State Container -->
        <asp:Panel ID="pnlNoRequests" runat="server" Visible="false" CssClass="empty-requests-box">
            <i class="fa-regular fa-folder-open" style="font-size: 42px; color: #94a3b8; margin-bottom: 12px;"></i>
            <h3 style="font-size: 16px; color: #1e293b; margin-bottom: 6px;">No rental requests found</h3>
            <p style="font-size: 13px; color: #64748b;">There are no requests matching the selected filter status.</p>
        </asp:Panel>

        <!-- Requests Listing Repeater -->
        <div class="requests-list">
            <asp:Repeater ID="rptRentalRequests" runat="server" OnItemCommand="rptRentalRequests_ItemCommand">
                <ItemTemplate>
                    <div class="request-card">
                        
                        <!-- Tenant Information -->
                        <div class="tenant-group">
                            <img src='<%# ResolveUrl(Eval("UserImage").ToString()) %>' alt='<%# Eval("FullName") %>' class="tenant-avatar" />
                            <div class="tenant-details">
                                <h3><%# Eval("FullName") %></h3>
                                <p><%# Eval("Email") %></p>
                                <p><%# Eval("Phone") %></p>
                            </div>
                        </div>

                        <!-- Room & Date Meta -->
                        <div class="request-meta-grid">
                            <span class="meta-label">Room:</span>
                            <span class="meta-value"><%# Eval("RoomTitle") %></span>

                            <span class="meta-label">Requested On:</span>
                            <span class="meta-value"><%# Eval("CreatedAt", "{0:dd MMM yyyy}") %></span>

                            <span class="meta-label">Move-in Date:</span>
                            <span class="meta-value"><%# Eval("MoveInDate", "{0:dd MMM yyyy}") %></span>
                        </div>

                        <!-- Status & Action Buttons -->
                        <div class="status-actions-group">
                            <div class='<%# "status-banner " + GetStatusBannerClass(Eval("BookingStatus").ToString()) %>'>
                                <%# Eval("BookingStatus") %>
                            </div>

                            <div class="action-button-stack">
                                <!-- Actions for Pending state -->
                                <asp:PlaceHolder ID="phPendingActions" runat="server" Visible='<%# Eval("BookingStatus").ToString() == "Pending" %>'>
                                    <asp:Button ID="btnApprove" runat="server" Text="Approve" CssClass="btn-request-action btn-approve"
                                        CommandName="ApproveRequest" CommandArgument='<%# Eval("BookingId") %>' />
                                    <asp:Button ID="btnReject" runat="server" Text="Reject" CssClass="btn-request-action btn-reject"
                                        CommandName="RejectRequest" CommandArgument='<%# Eval("BookingId") %>' />
                                </asp:PlaceHolder>

                                <!-- Action for Approved or Rejected state -->
                                <asp:PlaceHolder ID="phResolvedActions" runat="server" Visible='<%# Eval("BookingStatus").ToString() != "Pending" %>'>
                                    <a href='<%# ResolveUrl("~/Owner/OwnerRoomDetails.aspx?id=" + Eval("RoomId")) %>' class="btn-request-action btn-view-details">
                                        View Details
                                    </a>
                                </asp:PlaceHolder>
                            </div>
                        </div>

                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

    </div>
</asp:Content>
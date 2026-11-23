<%@ Page Title="Room Verification" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="RoomVerification.aspx.cs" Inherits="RentalStay.Admin.RoomVerification" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .verification-container {
            width: 100%;
            max-width: 100%;
            margin: 0;
            padding: 0;
        }

        /* Top Header Row */
        .page-header-row {
            margin-bottom: 24px;
        }

        .header-title-meta h1 {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .header-title-meta p {
            font-size: 13px;
            color: #64748b;
        }

        /* Toolbar Row */
        .controls-toolbar-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            margin-bottom: 24px;
            flex-wrap: wrap;
        }

        .status-tabs-list {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .tab-filter-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 18px;
            border-radius: 20px;
            border: 1px solid var(--border);
            background: #ffffff;
            font-size: 13px;
            font-weight: 600;
            color: #475569;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.2s;
        }

        .tab-filter-btn:hover {
            border-color: #cbd5e1;
            background: #f8fafc;
        }

        .tab-filter-btn.active {
            background-color: #eafaf1;
            color: #196f3d;
            border-color: #a7f3d0;
            font-weight: 700;
        }

        .tab-count-badge {
            padding: 2px 7px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 700;
            background: #f1f5f9;
            color: #64748b;
        }

        .tab-filter-btn.active .tab-count-badge {
            background: #196f3d;
            color: #ffffff;
        }

        /* Search & Filter Controls */
        .search-filter-group {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .search-box-input {
            position: relative;
            width: 270px;
        }

        .search-box-input input {
            width: 100%;
            padding: 9px 36px 9px 34px;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            color: #1e293b;
            outline: none;
            background: #ffffff;
            transition: border-color 0.2s;
        }

        .search-box-input input:focus {
            border-color: var(--primary);
        }

        .search-icon-left {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #94a3b8;
            font-size: 13px;
        }

        .search-submit-btn {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            border: none;
            background: none;
            color: #94a3b8;
            cursor: pointer;
            font-size: 12px;
        }

        .filter-select-btn {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 9px 16px;
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            color: #475569;
            outline: none;
            cursor: pointer;
        }

        /* Table Card Container */
        .table-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            width: 100%;
        }

        .verification-table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }

        .verification-table th {
            background: #f8fafc;
            padding: 16px 20px;
            font-size: 11px;
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 1px solid var(--border);
            white-space: nowrap;
        }

        .verification-table td {
            padding: 18px 20px;
            font-size: 13px;
            color: #334155;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            white-space: nowrap;
        }

        .verification-table tr:last-child td {
            border-bottom: none;
        }

        .verification-table tr:hover {
            background-color: #fafbfc;
        }

        /* Typography & Cells */
        .title-text {
            font-size: 13px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 3px;
        }

        .sub-meta-text {
            font-size: 11px;
            color: #94a3b8;
            line-height: 1.3;
        }

        .location-cell {
            display: flex;
            align-items: flex-start;
            gap: 6px;
            font-size: 12px;
            color: #475569;
            line-height: 1.4;
            max-width: 220px;
            white-space: normal;
        }

        .location-cell i {
            color: #94a3b8;
            margin-top: 3px;
            font-size: 12px;
        }

        .datetime-cell {
            display: flex;
            align-items: flex-start;
            gap: 8px;
            font-size: 12px;
            color: #475569;
        }

        .datetime-cell i {
            color: #94a3b8;
            margin-top: 3px;
            font-size: 13px;
        }

        .datetime-text {
            line-height: 1.4;
        }

        /* Status Pills */
        .status-pill {
            display: inline-block;
            padding: 4px 14px;
            border-radius: 14px;
            font-size: 11px;
            font-weight: 700;
            text-align: center;
            min-width: 82px;
        }

        .status-pending {
            background-color: #fff7ed;
            color: #ea580c;
        }

        .status-approved {
            background-color: #dcfce7;
            color: #15803d;
        }

        .status-rejected {
            background-color: #fee2e2;
            color: #dc2626;
        }

        /* Action Buttons */
        .actions-cell {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .btn-action-outline {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            padding: 6px 14px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            background: #ffffff;
            transition: all 0.2s;
        }

        .btn-approve {
            color: #16a34a;
            border: 1px solid #86efac;
        }

        .btn-approve:hover {
            background-color: #f0fdf4;
            border-color: #16a34a;
        }

        .btn-reject {
            color: #ef4444;
            border: 1px solid #fca5a5;
        }

        .btn-reject:hover {
            background-color: #fef2f2;
            border-color: #ef4444;
        }

        .label-resolved-action {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 12px;
            font-weight: 600;
            color: #94a3b8;
            padding: 6px 8px;
        }

        .empty-records-box {
            padding: 60px 20px;
            text-align: center;
        }

        .empty-records-box i {
            font-size: 42px;
            color: #94a3b8;
            margin-bottom: 12px;
        }

        .empty-records-box h3 {
            font-size: 16px;
            color: #1e293b;
            margin-bottom: 6px;
        }

        .empty-records-box p {
            font-size: 13px;
            color: #64748b;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="verification-container">
        
        <!-- Header Row -->
        <div class="page-header-row">
            <div class="header-title-meta">
                <h1>Room Verification</h1>
                <p>Approve or reject rooms submitted by owners.</p>
            </div>
        </div>

        <!-- Controls Toolbar -->
        <div class="controls-toolbar-row">
            
            <!-- Filter Tabs -->
            <div class="status-tabs-list">
                <a href='<%= ResolveUrl("~/Admin/RoomVerification.aspx?status=All") %>' class='<%= GetTabClass("All") %>'>
                    All Rooms <span class="tab-count-badge"><%= CountAll %></span>
                </a>

                <a href='<%= ResolveUrl("~/Admin/RoomVerification.aspx?status=Pending") %>' class='<%= GetTabClass("Pending") %>'>
                    Pending <span class="tab-count-badge"><%= CountPending %></span>
                </a>

                <a href='<%= ResolveUrl("~/Admin/RoomVerification.aspx?status=Approved") %>' class='<%= GetTabClass("Approved") %>'>
                    Approved <span class="tab-count-badge"><%= CountApproved %></span>
                </a>

                <a href='<%= ResolveUrl("~/Admin/RoomVerification.aspx?status=Rejected") %>' class='<%= GetTabClass("Rejected") %>'>
                    Rejected <span class="tab-count-badge"><%= CountRejected %></span>
                </a>
            </div>

            <!-- Search & Filter Options -->
            <div class="search-filter-group">
                <div class="search-box-input">
                    <i class="fa-solid fa-magnifying-glass search-icon-left"></i>
                    <asp:TextBox ID="txtSearch" runat="server" placeholder="Search by room name or owner..."></asp:TextBox>
                    <asp:LinkButton ID="btnSearch" runat="server" CssClass="search-submit-btn" OnClick="btnSearch_Click">
                        <i class="fa-solid fa-arrow-right"></i>
                    </asp:LinkButton>
                </div>

                <asp:DropDownList ID="ddlSortFilter" runat="server" CssClass="filter-select-btn" AutoPostBack="true" OnSelectedIndexChanged="ddlSortFilter_SelectedIndexChanged">
                    <asp:ListItem Text="Filters" Value="Default"></asp:ListItem>
                    <asp:ListItem Text="Newest First" Value="Newest"></asp:ListItem>
                    <asp:ListItem Text="Oldest First" Value="Oldest"></asp:ListItem>
                </asp:DropDownList>
            </div>

        </div>

        <!-- Room Verification Table Card -->
        <div class="table-card">
            <asp:Panel ID="pnlNoRecords" runat="server" Visible="false" CssClass="empty-records-box">
                <i class="fa-regular fa-clipboard"></i>
                <h3>No room requests found</h3>
                <p>No room verification requests match the selected status or search query.</p>
            </asp:Panel>

            <asp:Repeater ID="rptVerification" runat="server" OnItemCommand="rptVerification_ItemCommand">
                <HeaderTemplate>
                    <table class="verification-table">
                        <thead>
                            <tr>
                                <th>Room Details</th>
                                <th>Owner Details</th>
                                <th>Location</th>
                                <th>Submitted On</th>
                                <th>Status</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                </HeaderTemplate>
                <ItemTemplate>
                    <tr>
                        <!-- Room Details -->
                        <td>
                            <div class="title-text"><%# Eval("Title") %></div>
                            <div class="sub-meta-text"><%# Eval("RoomSpecs") %></div>
                        </td>

                        <!-- Owner Details -->
                        <td>
                            <div class="title-text"><%# Eval("OwnerName") %></div>
                            <div class="sub-meta-text"><%# Eval("Phone") %></div>
                            <div class="sub-meta-text"><%# Eval("Email") %></div>
                        </td>

                        <!-- Location -->
                        <td>
                            <div class="location-cell">
                                <i class="fa-solid fa-location-dot"></i>
                                <span><%# Eval("Address") %></span>
                            </div>
                        </td>

                        <!-- Submitted On -->
                        <td>
                            <div class="datetime-cell">
                                <i class="fa-regular fa-calendar"></i>
                                <div class="datetime-text">
                                    <%# Eval("CreatedAt", "{0:dd MMM yyyy}") %><br />
                                    <%# Eval("CreatedAt", "{0:hh:mm tt}") %>
                                </div>
                            </div>
                        </td>

                        <!-- Status Badge -->
                        <td>
                            <span class='<%# "status-pill " + GetStatusBadgeClass(Eval("Status").ToString()) %>'>
                                <%# Eval("Status") %>
                            </span>
                        </td>

                        <!-- Actions -->
                        <td>
                            <div class="actions-cell">
                                <!-- Actions for Pending state: Approve and Reject -->
                                <asp:PlaceHolder ID="phPendingActions" runat="server" Visible='<%# Eval("Status").ToString() == "Pending" %>'>
                                    <asp:LinkButton ID="btnApprove" runat="server" CssClass="btn-action-outline btn-approve"
                                        CommandName="ApproveRoom" CommandArgument='<%# Eval("RoomId") %>'>
                                        <i class="fa-solid fa-check"></i> Approve
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnReject" runat="server" CssClass="btn-action-outline btn-reject"
                                        CommandName="RejectRoom" CommandArgument='<%# Eval("RoomId") %>'>
                                        <i class="fa-solid fa-xmark"></i> Reject
                                    </asp:LinkButton>
                                </asp:PlaceHolder>

                                <!-- State for Approved -->
                                <asp:PlaceHolder ID="phApprovedState" runat="server" Visible='<%# Eval("Status").ToString() == "Approved" %>'>
                                    <span class="label-resolved-action">
                                        <i class="fa-solid fa-check"></i> Approved
                                    </span>
                                </asp:PlaceHolder>

                                <!-- State for Rejected -->
                                <asp:PlaceHolder ID="phRejectedState" runat="server" Visible='<%# Eval("Status").ToString() == "Rejected" %>'>
                                    <span class="label-resolved-action">
                                        <i class="fa-solid fa-xmark"></i> Rejected
                                    </span>
                                </asp:PlaceHolder>
                            </div>
                        </td>
                    </tr>
                </ItemTemplate>
                <FooterTemplate>
                        </tbody>
                    </table>
                </FooterTemplate>
            </asp:Repeater>
        </div>

    </div>
</asp:Content>
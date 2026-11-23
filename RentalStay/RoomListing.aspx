<%@ Page Title="Browse Rooms" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="RoomListing.aspx.cs" Inherits="RentalStay.RoomListing" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .listing-container {
            max-width: 1240px;
            margin: 30px auto;
            padding: 0 20px;
        }

        .listing-header h1 {
            font-size: 28px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 20px;
        }

        /* Top Horizontal Search Bar */
        .top-search-panel {
            background: #ffffff;
            border-radius: 16px;
            border: 1px solid var(--border);
            padding: 16px 20px;
            display: flex;
            align-items: center;
            gap: 16px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.03);
            margin-bottom: 35px;
        }

        .top-search-group {
            flex: 1;
            display: flex;
            flex-direction: column;
            gap: 4px;
        }

        .top-search-group label {
            font-size: 11px;
            font-weight: 700;
            color: #475569;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .top-search-input-box {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .top-search-input-box i {
            color: #94a3b8;
            font-size: 14px;
        }

        .top-search-input-box input, 
        .top-search-input-box select {
            width: 100%;
            border: none;
            outline: none;
            font-size: 13px;
            font-weight: 500;
            color: #1e293b;
            background: transparent;
        }

        .top-search-divider {
            width: 1px;
            height: 38px;
            background-color: var(--border);
        }

        .btn-search-main {
            background-color: var(--primary);
            color: #ffffff;
            border: none;
            border-radius: 10px;
            padding: 12px 28px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-search-main:hover {
            background-color: var(--primary-dark);
        }

        /* Two-Column Grid Layout */
        .listing-layout {
            display: grid;
            grid-template-columns: 260px 1fr;
            gap: 30px;
            align-items: start;
        }

        /* Left Filter Sidebar */
        .filter-sidebar {
            background: #ffffff;
            border-radius: 16px;
            border: 1px solid var(--border);
            padding: 24px;
        }

        .filter-top-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 1px solid var(--border);
        }

        .filter-top-bar h3 {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
        }

        .btn-clear-filter {
            font-size: 12px;
            color: var(--primary);
            text-decoration: none;
            font-weight: 600;
        }

        .filter-section {
            margin-bottom: 22px;
        }

        .filter-title {
            font-size: 13px;
            font-weight: 700;
            color: #1e293b;
            margin-bottom: 12px;
        }

        .filter-checkbox-list {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }

        .filter-check-item {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 13px;
            color: #475569;
            cursor: pointer;
        }

        .filter-check-item input[type="checkbox"],
        .filter-check-item input[type="radio"] {
            accent-color: var(--primary);
            cursor: pointer;
            width: 15px;
            height: 15px;
        }

        /* Right Room Cards List */
        .results-bar {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .results-count {
            font-size: 13px;
            color: #64748b;
        }

        .results-count b {
            color: #0f172a;
        }

        .sort-select {
            padding: 6px 12px;
            border-radius: 8px;
            border: 1px solid var(--border);
            font-size: 12px;
            color: #475569;
            outline: none;
            background: #ffffff;
        }

        .room-horizontal-card {
            background: #ffffff;
            border-radius: 16px;
            border: 1px solid var(--border);
            overflow: hidden;
            display: flex;
            margin-bottom: 20px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.02);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .room-horizontal-card:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.06);
        }

        .card-img-side {
            position: relative;
            width: 250px;
            min-width: 250px;
            height: 195px;
        }

        .card-img-side img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .badge-popular {
            position: absolute;
            top: 12px;
            left: 12px;
            background: var(--primary);
            color: #ffffff;
            font-size: 9px;
            font-weight: 700;
            padding: 4px 8px;
            border-radius: 12px;
            text-transform: uppercase;
        }

        .card-fav-btn {
            position: absolute;
            top: 12px;
            right: 12px;
            width: 28px;
            height: 28px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.9);
            display: flex;
            align-items: center;
            justify-content: center;
            color: #64748b;
            cursor: pointer;
            border: none;
        }

        .card-body-side {
            flex: 1;
            padding: 20px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .card-main-info h3 {
            font-size: 17px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .card-location {
            font-size: 12px;
            color: #64748b;
            display: flex;
            align-items: center;
            gap: 5px;
            margin-bottom: 12px;
        }

        .card-specs {
            display: flex;
            align-items: center;
            gap: 16px;
            font-size: 12px;
            color: #64748b;
            margin-bottom: 12px;
        }

        .card-specs span {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .amenities-pills {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .amenity-pill {
            background-color: #f1f5f9;
            color: #475569;
            font-size: 11px;
            font-weight: 600;
            padding: 3px 8px;
            border-radius: 6px;
        }

        .card-price-action {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: 14px;
            padding-top: 14px;
            border-top: 1px solid #f8fafc;
        }

        .price-text {
            font-size: 20px;
            font-weight: 800;
            color: #0f172a;
        }

        .price-text small {
            font-size: 12px;
            font-weight: 500;
            color: #94a3b8;
        }

        .btn-view-details {
            background: var(--primary);
            color: #ffffff;
            text-decoration: none;
            padding: 9px 20px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
            transition: background 0.2s;
        }

        .btn-view-details:hover {
            background: var(--primary-dark);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="listing-container">
        
        <div class="listing-header">
            <h1>Find Your Perfect Room</h1>
        </div>

        <!-- Top Search Box -->
        <div class="top-search-panel">
            <div class="top-search-group">
                <label>Location</label>
                <div class="top-search-input-box">
                    <i class="fa-solid fa-location-dot"></i>
                    <asp:TextBox ID="txtSearchLocation" runat="server" placeholder="Bangalore"></asp:TextBox>
                </div>
            </div>

            <div class="top-search-divider"></div>

            <div class="top-search-group">
                <label>Move-In Date</label>
                <div class="top-search-input-box">
                    <i class="fa-regular fa-calendar"></i>
                    <asp:TextBox ID="txtMoveDate" runat="server" TextMode="Date"></asp:TextBox>
                </div>
            </div>

            <div class="top-search-divider"></div>

            <div class="top-search-group">
                <label>Room Type</label>
                <div class="top-search-input-box">
                    <asp:DropDownList ID="ddlRoomType" runat="server">
                        <asp:ListItem Text="Any" Value=""></asp:ListItem>
                        <asp:ListItem Text="Single Room" Value="Single"></asp:ListItem>
                        <asp:ListItem Text="Shared Room" Value="Shared"></asp:ListItem>
                        <asp:ListItem Text="Studio Room" Value="Studio"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="top-search-divider"></div>

            <div class="top-search-group">
                <label>Price Range</label>
                <div class="top-search-input-box">
                    <asp:DropDownList ID="ddlPriceRange" runat="server">
                        <asp:ListItem Text="Any Price" Value=""></asp:ListItem>
                        <asp:ListItem Text="₹0 - ₹10,000" Value="0-10000"></asp:ListItem>
                        <asp:ListItem Text="₹10,000 - ₹15,000" Value="10000-15000"></asp:ListItem>
                        <asp:ListItem Text="₹15,000 - ₹25,000" Value="15000-25000"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <asp:Button ID="btnSearchRooms" runat="server" Text="Search" CssClass="btn-search-main" OnClick="btnSearchRooms_Click" />
        </div>

        <!-- 2 Column Layout: Sidebar + List -->
        <div class="listing-layout">
            
            <!-- Left Filter Sidebar -->
            <aside class="filter-sidebar">
                <div class="filter-top-bar">
                    <h3>Filters</h3>
                    <asp:LinkButton ID="btnClearAll" runat="server" CssClass="btn-clear-filter" OnClick="btnClearAll_Click">Clear All</asp:LinkButton>
                </div>

                <div class="filter-section">
                    <div class="filter-title">Location</div>
                    <div class="filter-checkbox-list">
                        <label class="filter-check-item"><asp:CheckBox ID="chkKoramangala" runat="server" AutoPostBack="true" OnCheckedChanged="FilterChanged" /> Koramangala</label>
                        <label class="filter-check-item"><asp:CheckBox ID="chkHSR" runat="server" AutoPostBack="true" OnCheckedChanged="FilterChanged" /> HSR Layout</label>
                        <label class="filter-check-item"><asp:CheckBox ID="chkIndiranagar" runat="server" AutoPostBack="true" OnCheckedChanged="FilterChanged" /> Indiranagar</label>
                        <label class="filter-check-item"><asp:CheckBox ID="chkBTM" runat="server" AutoPostBack="true" OnCheckedChanged="FilterChanged" /> BTM Layout</label>
                        <label class="filter-check-item"><asp:CheckBox ID="chkWhitefield" runat="server" AutoPostBack="true" OnCheckedChanged="FilterChanged" /> Whitefield</label>
                    </div>
                </div>

                <div class="filter-section">
                    <div class="filter-title">Room Type</div>
                    <div class="filter-checkbox-list">
                        <label class="filter-check-item"><input type="radio" name="rbRoomType" checked /> Single Room</label>
                        <label class="filter-check-item"><input type="radio" name="rbRoomType" /> Shared Room</label>
                        <label class="filter-check-item"><input type="radio" name="rbRoomType" /> Studio Room</label>
                        <label class="filter-check-item"><input type="radio" name="rbRoomType" /> PG / Hostel</label>
                    </div>
                </div>

                <div class="filter-section">
                    <div class="filter-title">Amenities</div>
                    <div class="filter-checkbox-list">
                        <label class="filter-check-item"><input type="checkbox" checked /> Wi-Fi</label>
                        <label class="filter-check-item"><input type="checkbox" checked /> AC</label>
                        <label class="filter-check-item"><input type="checkbox" /> Parking</label>
                        <label class="filter-check-item"><input type="checkbox" /> Food Included</label>
                    </div>
                </div>
            </aside>

            <!-- Right Room Cards List -->
            <main>
                <div class="results-bar">
                    <div class="results-count">
                        Showing <asp:Label ID="lblResultCount" runat="server" Font-Bold="true" Text="0"></asp:Label> results
                    </div>
                    <div>
                        <asp:DropDownList ID="ddlSortBy" runat="server" CssClass="sort-select" AutoPostBack="true" OnSelectedIndexChanged="ddlSortBy_SelectedIndexChanged">
                            <asp:ListItem Text="Sort by: Popular" Value="Popular"></asp:ListItem>
                            <asp:ListItem Text="Price: Low to High" Value="PriceLow"></asp:ListItem>
                            <asp:ListItem Text="Price: High to Low" Value="PriceHigh"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <!-- ADO.NET Repeater List -->
                <asp:Repeater ID="rptRoomList" runat="server">
                    <ItemTemplate>
                        <div class="room-horizontal-card">
                            <div class="card-img-side">
                                <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>' alt='<%# Eval("Title") %>' />
                                <span class="badge-popular">MOST POPULAR</span>
                                <button type="button" class="card-fav-btn"><i class="fa-regular fa-heart"></i></button>
                            </div>
                            <div class="card-body-side">
                                <div class="card-main-info">
                                    <h3><%# Eval("Title") %></h3>
                                    <div class="card-location">
                                        <i class="fa-solid fa-location-dot"></i> <%# Eval("City") %>, <%# Eval("Address") %>
                                    </div>
                                    <div class="card-specs">
                                        <span><i class="fa-solid fa-bed"></i> 1 Bed</span>
                                        <span><i class="fa-solid fa-bath"></i> 1 Bath</span>
                                        <span><i class="fa-solid fa-vector-square"></i> 120 sq.ft</span>
                                        <span><i class="fa-solid fa-stairs"></i> 2nd Floor</span>
                                    </div>
                                    <div class="amenities-pills">
                                        <span class="amenity-pill">Wi-Fi</span>
                                        <span class="amenity-pill">AC</span>
                                        <span class="amenity-pill">Parking</span>
                                    </div>
                                </div>

                                <div class="card-price-action">
                                    <div class="price-text">
                                        &#8377;<%# Eval("PricePerNight", "{0:N0}") %> <small>/ month</small>
                                    </div>
                                    <a href='<%# "RoomDetails.aspx?id=" + Eval("RoomId") %>' class="btn-view-details">View Details</a>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </main>

        </div>
    </div>
</asp:Content>
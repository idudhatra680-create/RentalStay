<%@ Page Title="Add New Room" Language="C#" MasterPageFile="~/Owner/Owner.Master" AutoEventWireup="true" CodeBehind="AddRoom.aspx.cs" Inherits="RentalStay.Owner.AddRoom" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .add-room-container {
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

        /* Two Column Layout */
        .forms-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
            margin-bottom: 24px;
        }

        .form-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
            height: fit-content;
        }

        .form-card h2 {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 20px;
        }

        .field-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 16px;
        }

        .field-group.no-margin {
            margin-bottom: 0;
        }

        .field-row-2col {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            margin-bottom: 16px;
        }

        label {
            font-size: 12px;
            font-weight: 600;
            color: #334155;
        }

        label span.req {
            color: #ef4444;
        }

        .input-control {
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

        .input-control:focus {
            border-color: var(--primary);
        }

        textarea.input-control {
            resize: vertical;
            min-height: 85px;
        }

        .validator-error {
            color: #ef4444;
            font-size: 11px;
            font-weight: 500;
            margin-top: 3px;
            display: block;
        }

        .char-counter {
            font-size: 11px;
            color: #94a3b8;
            text-align: right;
            margin-top: 4px;
        }

        /* Facilities Checkbox List */
        .facilities-card {
            margin-top: 24px;
        }

        .facilities-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px 20px;
        }

        .facility-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: #334155;
            cursor: pointer;
        }

        .facility-item input[type="checkbox"] {
            width: 16px;
            height: 16px;
            accent-color: var(--primary);
            cursor: pointer;
        }

        /* Upload Area */
        .upload-section-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 24px;
            margin-bottom: 28px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .upload-section-card h2 {
            font-size: 16px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 16px;
        }

        .upload-dropzone {
            border: 2px dashed #cbd5e1;
            border-radius: 12px;
            padding: 40px 20px;
            text-align: center;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            background: #fafafa;
        }

        .upload-icon-circle {
            width: 44px;
            height: 44px;
            border-radius: 50%;
            background: #eff6ff;
            color: #2563eb;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
            margin-bottom: 12px;
        }

        .upload-text {
            font-size: 13px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 4px;
        }

        .upload-subtext {
            font-size: 11px;
            color: #94a3b8;
            margin-bottom: 16px;
        }

        .btn-choose-file {
            padding: 8px 18px;
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            color: #334155;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-choose-file:hover {
            border-color: var(--primary);
            color: var(--primary);
        }

        .file-note {
            font-size: 11px;
            color: #94a3b8;
            margin-top: 10px;
        }

        /* Bottom Action Buttons */
        .bottom-actions-row {
            display: flex;
            align-items: center;
            justify-content: flex-end;
            gap: 12px;
            margin-bottom: 40px;
        }

        .btn-cancel {
            padding: 10px 24px;
            border-radius: 8px;
            border: 1px solid var(--border);
            background: #ffffff;
            color: #475569;
            font-size: 13px;
            font-weight: 700;
            text-decoration: none;
            cursor: pointer;
        }

        .btn-cancel:hover {
            background: #f8fafc;
        }

        .btn-save-room {
            padding: 10px 28px;
            border-radius: 8px;
            border: none;
            background: var(--primary);
            color: #ffffff;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-save-room:hover {
            background: var(--primary-dark);
        }

        /* Notification */
        .notification-card {
            padding: 12px 18px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .notif-success {
            background: #f0fdf4;
            color: #166534;
            border: 1px solid #bbf7d0;
        }

        .notif-danger {
            background: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="add-room-container">
        
        <!-- Header -->
        <div class="page-header-row">
            <h1>Add New Room</h1>
            <p>Add details of your room to list it for rent.</p>
        </div>

        <asp:Panel ID="pnlAlert" runat="server" Visible="false">
            <asp:Label ID="lblAlertMsg" runat="server"></asp:Label>
        </asp:Panel>

        <!-- 2 Column Forms Grid -->
        <div class="forms-grid">
            
            <!-- Left Card: Basic Information -->
            <div class="form-card">
                <h2>Basic Information</h2>

                <!-- Room Title -->
                <div class="field-group">
                    <label>Room Title <span class="req">*</span></label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="input-control" placeholder="e.g., Deluxe Room #101"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" 
                        ErrorMessage="Room title is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <!-- Room Type & Rent -->
                <div class="field-row-2col">
                    <div class="field-group no-margin">
                        <label>Room Type <span class="req">*</span></label>
                        <asp:DropDownList ID="ddlRoomType" runat="server" CssClass="input-control">
                            <asp:ListItem Text="Select Room Type" Value=""></asp:ListItem>
                            <asp:ListItem Text="Single Room" Value="Single Room"></asp:ListItem>
                            <asp:ListItem Text="Deluxe Room" Value="Deluxe Room"></asp:ListItem>
                            <asp:ListItem Text="Premium Room" Value="Premium Room"></asp:ListItem>
                            <asp:ListItem Text="Shared Bed" Value="Shared Bed"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvType" runat="server" ControlToValidate="ddlRoomType" 
                            InitialValue="" ErrorMessage="Select a room type." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="field-group no-margin">
                        <label>Rent (&#8377;) <span class="req">*</span></label>
                        <asp:TextBox ID="txtRent" runat="server" CssClass="input-control" placeholder="Enter monthly rent" TextMode="Number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvRent" runat="server" ControlToValidate="txtRent" 
                            ErrorMessage="Rent amount is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RangeValidator ID="rngRent" runat="server" ControlToValidate="txtRent" 
                            MinimumValue="500" MaximumValue="500000" Type="Double" 
                            ErrorMessage="Enter a valid monthly rent." CssClass="validator-error" Display="Dynamic"></asp:RangeValidator>
                    </div>
                </div>

                <!-- Security Deposit & Room Size -->
                <div class="field-row-2col">
                    <div class="field-group no-margin">
                        <label>Security Deposit (&#8377;)</label>
                        <asp:TextBox ID="txtDeposit" runat="server" CssClass="input-control" placeholder="Enter security deposit" TextMode="Number"></asp:TextBox>
                    </div>

                    <div class="field-group no-margin">
                        <label>Room Size (sq.ft)</label>
                        <asp:TextBox ID="txtSize" runat="server" CssClass="input-control" placeholder="Enter room size" TextMode="Number"></asp:TextBox>
                    </div>
                </div>

                <!-- Floor -->
                <div class="field-group">
                    <label>Floor <span class="req">*</span></label>
                    <asp:DropDownList ID="ddlFloor" runat="server" CssClass="input-control">
                        <asp:ListItem Text="Select Floor" Value=""></asp:ListItem>
                        <asp:ListItem Text="Ground Floor" Value="Ground Floor"></asp:ListItem>
                        <asp:ListItem Text="1st Floor" Value="1st Floor"></asp:ListItem>
                        <asp:ListItem Text="2nd Floor" Value="2nd Floor"></asp:ListItem>
                        <asp:ListItem Text="3rd Floor" Value="3rd Floor"></asp:ListItem>
                        <asp:ListItem Text="4th Floor & Above" Value="4th Floor & Above"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvFloor" runat="server" ControlToValidate="ddlFloor" 
                        InitialValue="" ErrorMessage="Please select a floor." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <!-- Description -->
                <div class="field-group no-margin">
                    <label>Description <span class="req">*</span></label>
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" CssClass="input-control" 
                        placeholder="Write a short description about the room..." MaxLength="200" onkeyup="updateCount(this)"></asp:TextBox>
                    <div class="char-counter"><span id="lblCount">0</span>/200</div>
                    <asp:RequiredFieldValidator ID="rfvDesc" runat="server" ControlToValidate="txtDescription" 
                        ErrorMessage="Description is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>

            <!-- Right Column: Location & Facilities -->
            <div>
                <!-- Location Form Card -->
                <div class="form-card">
                    <h2>Location</h2>

                    <!-- Address -->
                    <div class="field-group">
                        <label>Address <span class="req">*</span></label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="input-control" placeholder="Enter full address"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAddr" runat="server" ControlToValidate="txtAddress" 
                            ErrorMessage="Address is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <!-- Locality & City -->
                    <div class="field-row-2col">
                        <div class="field-group no-margin">
                            <label>Locality <span class="req">*</span></label>
                            <asp:TextBox ID="txtLocality" runat="server" CssClass="input-control" placeholder="Enter locality"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvLoc" runat="server" ControlToValidate="txtLocality" 
                                ErrorMessage="Locality is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="field-group no-margin">
                            <label>City <span class="req">*</span></label>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="input-control" placeholder="Enter city"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" 
                                ErrorMessage="City is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>
                    </div>

                    <!-- Pincode -->
                    <div class="field-group no-margin">
                        <label>Pincode <span class="req">*</span></label>
                        <asp:TextBox ID="txtPincode" runat="server" CssClass="input-control" placeholder="Enter pincode" MaxLength="6"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPin" runat="server" ControlToValidate="txtPincode" 
                            ErrorMessage="Pincode is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="revPin" runat="server" ControlToValidate="txtPincode" 
                            ValidationExpression="^\d{6}$" ErrorMessage="Enter a valid 6-digit pincode." 
                            CssClass="validator-error" Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>
                </div>

                <!-- Facilities Form Card -->
                <div class="form-card facilities-card">
                    <h2>Room Facilities</h2>
                    <div class="facilities-grid">
                        <label class="facility-item">
                            <asp:CheckBox ID="chkWiFi" runat="server" /> Wi-Fi
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkFurnished" runat="server" Checked="true" /> Furnished
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkTV" runat="server" /> TV
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkParking" runat="server" Checked="true" /> Parking
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkAC" runat="server" /> Air Conditioner
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkWater" runat="server" Checked="true" /> Water Supply
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkBathroom" runat="server" Checked="true" /> Attached Bathroom
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkPowerBackup" runat="server" /> Power Backup
                        </label>
                    </div>
                </div>
            </div>

        </div>

        <!-- Room Images Upload Section -->
        <div class="upload-section-card">
            <h2>Room Images</h2>
            <div class="upload-dropzone">
                <div class="upload-icon-circle">
                    <i class="fa-solid fa-cloud-arrow-up"></i>
                </div>
                <div class="upload-text">Upload Images</div>
                <div class="upload-subtext">PNG, JPG up to 5MB</div>

                <!-- FileUpload Triggered by UI Button -->
                <asp:FileUpload ID="fuRoomImages" runat="server" Style="display: none;" onchange="showSelectedFiles(this)" />
                <button type="button" class="btn-choose-file" onclick="document.getElementById('<%= fuRoomImages.ClientID %>').click()">
                    Choose Files
                </button>
                <div id="selectedFileName" class="file-note">You can upload room images</div>
            </div>
        </div>

        <!-- Bottom Action Buttons -->
        <div class="bottom-actions-row">
            <a href='<%= ResolveUrl("~/Owner/MyRooms.aspx") %>' class="btn-cancel">Cancel</a>
            <asp:Button ID="btnSaveRoom" runat="server" Text="Save Room" CssClass="btn-save-room" OnClick="btnSaveRoom_Click" />
        </div>

    </div>

    <script type="text/javascript">
        function updateCount(txt) {
            document.getElementById('lblCount').innerText = txt.value.length;
        }

        function showSelectedFiles(input) {
            if (input.files && input.files.length > 0) {
                document.getElementById('selectedFileName').innerText = input.files[0].name;
            }
        }
    </script>
</asp:Content>
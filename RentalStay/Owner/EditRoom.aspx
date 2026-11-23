<%@ Page Title="Edit Room" Language="C#" MasterPageFile="~/Owner/Owner.Master" AutoEventWireup="true" CodeBehind="EditRoom.aspx.cs" Inherits="RentalStay.Owner.EditRoom" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .edit-room-container {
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

        /* 3-Column Layout from Figma */
        .edit-grid-3col {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 24px;
            margin-bottom: 28px;
            align-items: start;
        }

        .form-card {
            background: #ffffff;
            border: 1px solid var(--border);
            border-radius: 16px;
            padding: 22px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .form-card h2 {
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
            margin-bottom: 18px;
        }

        .field-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
            margin-bottom: 14px;
        }

        .field-group.no-margin {
            margin-bottom: 0;
        }

        .field-row-2col {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-bottom: 14px;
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
            padding: 9px 12px;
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

        /* Facilities Section */
        .facilities-card {
            margin-top: 24px;
        }

        .facilities-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px 18px;
        }

        .facility-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 12px;
            color: #334155;
            cursor: pointer;
        }

        .facility-item input[type="checkbox"] {
            width: 16px;
            height: 16px;
            accent-color: var(--primary);
            cursor: pointer;
        }

        /* Room Images Grid in 3rd Column */
        .images-card {
            min-height: 280px;
        }

        .image-gallery-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-bottom: 14px;
        }

        .img-preview-box {
            position: relative;
            height: 95px;
            border-radius: 10px;
            overflow: hidden;
            border: 1px solid var(--border);
            background: #f8fafc;
        }

        .img-preview-box img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .btn-img-delete {
            position: absolute;
            top: 5px;
            right: 5px;
            width: 20px;
            height: 20px;
            background: rgba(255, 255, 255, 0.9);
            color: #64748b;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 11px;
            cursor: pointer;
            border: none;
            box-shadow: 0 1px 4px rgba(0,0,0,0.15);
        }

        .btn-img-delete:hover {
            color: #ef4444;
            background: #ffffff;
        }

        .add-more-box {
            height: 95px;
            border: 2px dashed #cbd5e1;
            border-radius: 10px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 4px;
            cursor: pointer;
            background: #fafafa;
            transition: all 0.2s;
        }

        .add-more-box:hover {
            border-color: var(--primary);
            background: #f0fdf4;
        }

        .add-more-box i {
            font-size: 18px;
            color: #64748b;
        }

        .add-more-box span {
            font-size: 11px;
            font-weight: 600;
            color: #475569;
        }

        .gallery-note {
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

        .btn-update-room {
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

        .btn-update-room:hover {
            background: var(--primary-dark);
        }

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
    <div class="edit-room-container">
        
        <!-- Page Header -->
        <div class="page-header-row">
            <h1>Edit Room</h1>
            <p>Update the details of your room.</p>
        </div>

        <asp:Panel ID="pnlAlert" runat="server" Visible="false">
            <asp:Label ID="lblAlertMsg" runat="server"></asp:Label>
        </asp:Panel>

        <!-- 3-Column Edit Form Grid -->
        <div class="edit-grid-3col">
            
            <!-- Column 1: Basic Information -->
            <div class="form-card">
                <h2>Basic Information</h2>

                <div class="field-group">
                    <label>Room Title <span class="req">*</span></label>
                    <asp:TextBox ID="txtTitle" runat="server" CssClass="input-control" placeholder="Deluxe Room #101"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle" 
                        ErrorMessage="Room title is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="field-row-2col">
                    <div class="field-group no-margin">
                        <label>Room Type <span class="req">*</span></label>
                        <asp:DropDownList ID="ddlRoomType" runat="server" CssClass="input-control">
                            <asp:ListItem Text="Select Room Type" Value=""></asp:ListItem>
                            <asp:ListItem Text="1 BHK" Value="1 BHK"></asp:ListItem>
                            <asp:ListItem Text="2 BHK" Value="2 BHK"></asp:ListItem>
                            <asp:ListItem Text="Single Room" Value="Single Room"></asp:ListItem>
                            <asp:ListItem Text="Deluxe Room" Value="Deluxe Room"></asp:ListItem>
                            <asp:ListItem Text="Premium Room" Value="Premium Room"></asp:ListItem>
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvType" runat="server" ControlToValidate="ddlRoomType" 
                            InitialValue="" ErrorMessage="Select room type." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="field-group no-margin">
                        <label>Rent (&#8377;) <span class="req">*</span></label>
                        <asp:TextBox ID="txtRent" runat="server" CssClass="input-control" placeholder="12000" TextMode="Number"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvRent" runat="server" ControlToValidate="txtRent" 
                            ErrorMessage="Rent is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>
                </div>

                <div class="field-row-2col">
                    <div class="field-group no-margin">
                        <label>Security Deposit (&#8377;)</label>
                        <asp:TextBox ID="txtDeposit" runat="server" CssClass="input-control" placeholder="24000" TextMode="Number"></asp:TextBox>
                    </div>

                    <div class="field-group no-margin">
                        <label>Pincode <span class="req">*</span></label>
                        <asp:TextBox ID="txtPincodeBasic" runat="server" CssClass="input-control" placeholder="560034" MaxLength="6"></asp:TextBox>
                    </div>
                </div>

                <div class="field-row-2col">
                    <div class="field-group no-margin">
                        <label>Room Size (sq.ft) <span class="req">*</span></label>
                        <asp:TextBox ID="txtSize" runat="server" CssClass="input-control" placeholder="120" TextMode="Number"></asp:TextBox>
                    </div>

                    <div class="field-group no-margin">
                        <label>Floor <span class="req">*</span></label>
                        <asp:DropDownList ID="ddlFloor" runat="server" CssClass="input-control">
                            <asp:ListItem Text="Select Floor" Value=""></asp:ListItem>
                            <asp:ListItem Text="Ground Floor" Value="Ground Floor"></asp:ListItem>
                            <asp:ListItem Text="1st Floor" Value="1st Floor"></asp:ListItem>
                            <asp:ListItem Text="2nd Floor" Value="2nd Floor"></asp:ListItem>
                            <asp:ListItem Text="3rd Floor" Value="3rd Floor"></asp:ListItem>
                            <asp:ListItem Text="4th Floor & Above" Value="4th Floor & Above"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="field-group no-margin">
                    <label>Description <span class="req">*</span></label>
                    <asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" CssClass="input-control" 
                        placeholder="A fully furnished deluxe room with attached bathroom..." MaxLength="300" onkeyup="updateCount(this)"></asp:TextBox>
                    <div class="char-counter"><span id="lblCount">0</span>/300</div>
                    <asp:RequiredFieldValidator ID="rfvDesc" runat="server" ControlToValidate="txtDescription" 
                        ErrorMessage="Description is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
            </div>

            <!-- Column 2: Location & Facilities -->
            <div>
                <div class="form-card">
                    <h2>Location</h2>

                    <div class="field-group">
                        <label>Address <span class="req">*</span></label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="input-control" placeholder="123, 4th Block, Koramangala"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvAddr" runat="server" ControlToValidate="txtAddress" 
                            ErrorMessage="Address is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="field-group">
                        <label>Locality <span class="req">*</span></label>
                        <asp:TextBox ID="txtLocality" runat="server" CssClass="input-control" placeholder="Koramangala"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvLoc" runat="server" ControlToValidate="txtLocality" 
                            ErrorMessage="Locality is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="field-row-2col">
                        <div class="field-group no-margin">
                            <label>City <span class="req">*</span></label>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="input-control" placeholder="Bangalore"></asp:TextBox>
                            <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" 
                                ErrorMessage="City is required." CssClass="validator-error" Display="Dynamic"></asp:RequiredFieldValidator>
                        </div>

                        <div class="field-group no-margin">
                            <label>Pincode <span class="req">*</span></label>
                            <asp:TextBox ID="txtPincodeLocation" runat="server" CssClass="input-control" placeholder="560034" MaxLength="6"></asp:TextBox>
                            <asp:RegularExpressionValidator ID="revPin" runat="server" ControlToValidate="txtPincodeLocation" 
                                ValidationExpression="^\d{6}$" ErrorMessage="Enter 6-digit pin." 
                                CssClass="validator-error" Display="Dynamic"></asp:RegularExpressionValidator>
                        </div>
                    </div>
                </div>

                <!-- Room Facilities -->
                <div class="form-card facilities-card">
                    <h2>Room Facilities</h2>
                    <div class="facilities-grid">
                        <label class="facility-item">
                            <asp:CheckBox ID="chkWiFi" runat="server" Checked="true" /> Wi-Fi
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkFurnished" runat="server" Checked="true" /> Furnished
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkTV" runat="server" /> TV
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkParking" runat="server" /> Parking
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkAC" runat="server" Checked="true" /> Air Conditioner
                        </label>
                        <label class="facility-item">
                            <asp:CheckBox ID="chkWater" runat="server" /> Water Supply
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

            <!-- Column 3: Room Images -->
            <div class="form-card images-card">
                <h2>Room Images</h2>
                
                <div class="image-gallery-grid">
                    <!-- Existing Primary Image -->
                    <div class="img-preview-box">
                        <asp:Image ID="imgPreview1" runat="server" ImageUrl="https://images.unsplash.com/photo-1598928506311-c55ded91a20c?auto=format&fit=crop&w=300&q=80" />
                        <button type="button" class="btn-img-delete" onclick="removeImage(this)">&times;</button>
                    </div>

                    <!-- Existing Secondary Image 1 -->
                    <div class="img-preview-box">
                        <asp:Image ID="imgPreview2" runat="server" ImageUrl="https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?auto=format&fit=crop&w=300&q=80" />
                        <button type="button" class="btn-img-delete" onclick="removeImage(this)">&times;</button>
                    </div>

                    <!-- Existing Secondary Image 2 -->
                    <div class="img-preview-box">
                        <asp:Image ID="imgPreview3" runat="server" ImageUrl="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?auto=format&fit=crop&w=300&q=80" />
                        <button type="button" class="btn-img-delete" onclick="removeImage(this)">&times;</button>
                    </div>

                    <!-- Add More Trigger -->
                    <div class="add-more-box" onclick="document.getElementById('<%= fuEditImages.ClientID %>').click()">
                        <i class="fa-solid fa-plus"></i>
                        <span>Add More</span>
                    </div>
                </div>

                <asp:FileUpload ID="fuEditImages" runat="server" Style="display: none;" onchange="showNewUploadNotice(this)" />
                <div id="uploadNotice" class="gallery-note">You can upload up to 6 images</div>
            </div>

        </div>

        <!-- Bottom Action Buttons -->
        <div class="bottom-actions-row">
            <a href='<%= ResolveUrl("~/Owner/MyRooms.aspx") %>' class="btn-cancel">Cancel</a>
            <asp:Button ID="btnUpdateRoom" runat="server" Text="Update Room" CssClass="btn-update-room" OnClick="btnUpdateRoom_Click" />
        </div>

    </div>

    <script type="text/javascript">
        function updateCount(txt) {
            document.getElementById('lblCount').innerText = txt.value.length;
        }

        window.onload = function () {
            var desc = document.getElementById('<%= txtDescription.ClientID %>');
            if (desc) {
                document.getElementById('lblCount').innerText = desc.value.length;
            }
        };

        function showNewUploadNotice(input) {
            if (input.files && input.files.length > 0) {
                document.getElementById('uploadNotice').innerText = "Selected: " + input.files[0].name;
            }
        }

        function removeImage(btn) {
            var box = btn.parentElement;
            box.style.display = 'none';
        }
    </script>
</asp:Content>
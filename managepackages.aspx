<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="managepackages.aspx.cs" Inherits="managepackages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">
 <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<form id="Form1" runat="server">
        <div class="container">
            <h2>Add Package</h2>

            <div class="form-container">
                <!-- Image Upload Section -->
               <div class="image-upload">
    <asp:FileUpload ID="fuImage" runat="server" CssClass="form-control"  onchange="previewImage(this)" />
<asp:Image ID="imagePreview" runat="server" Width="300" Height="500" clientIDMode="Static" />
 <p>Drag and drop a file here or click below</p>
    <label for="fuImage">Upload Image</label>
</div>

                <!-- Form Fields Section -->
                <div class="form-fields">
                <asp:HiddenField ID="hfPackageId" runat="server" />

                    <div class="row">
                        <div class="column">
                            <label>Name</label>
                            <asp:TextBox ID="txtName" runat="server" CssClass="input-field" placeholder="Enter Name"></asp:TextBox>
                        </div>
                        <div class="column">
                            <label>Price</label>
                            <asp:TextBox ID="txtPrice" runat="server" CssClass="input-field" placeholder="Enter Price"></asp:TextBox>
                        </div>
                        <div class="column">
                            <label>Max People</label>
                            <asp:TextBox ID="txtMaxPeople" runat="server" CssClass="input-field" placeholder="Enter Capacity"></asp:TextBox>
                        </div>
                    </div>

                    <div class="row">
                        <div class="column">
                            <label>Category</label>
                            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="input-field">
                                <asp:ListItem Text="Select Category" Value="" />
                            </asp:DropDownList>
                        </div>
                        <div class="column">
                            <label>Description</label>
                            <asp:TextBox ID="txtDescription" runat="server" CssClass="input-field" TextMode="MultiLine" placeholder="Enter Description"></asp:TextBox>
                        </div>
                        <div class="column">
                            <label>Is Active</label>
                            <label class="switch">
                                <asp:CheckBox ID="chkActive" runat="server" />
                                <span class="slider round"></span>
                            </label>
                        </div>
                    </div>

                    <asp:Button ID="btnAddPackage" runat="server" CssClass="btn-add" Text="Add" OnClick="btnAddPackage_Click" />
                </div>
            </div>
     </div>
     
    <script type="text/javascript">
        function previewImage(input) {
            var file = input.files[0];
            if (file) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    var preview = document.getElementById('imagePreview');
                    var uploadText = document.getElementById('uploadText');
                    preview.src = e.target.result;
                    preview.style.display = 'block';
                    uploadText.style.display = 'none'; // Hide text after image is selected
                };
                reader.readAsDataURL(file);
            }
        }

    </script>

        <!-- Existing Packages Table -->
        
        <asp:GridView ID="gvPackages" runat="server" CssClass="table table-bordered"
    AutoGenerateColumns="False" DataKeyNames="package_id"   OnRowCommand="gvPackages_RowCommand" OnRowDeleting="gvPackages_RowDeleting"
                AllowPaging="True" PageSize="5" OnPageIndexChanging="gvPackages_PageIndexChanging">
    <Columns>
        <asp:TemplateField HeaderText="Edit">
    <ItemTemplate>
        <asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="btn btn-edit"
            CommandName="EditPackage" CommandArgument='<%# Eval("package_id") %>' />
    </ItemTemplate>
</asp:TemplateField>
                    <asp:CommandField ShowDeleteButton="True" ButtonType="Button" 
                        DeleteText="Delete" ControlStyle-CssClass="btn btn-delete" HeaderText="Delete" >
<ControlStyle CssClass="btn btn-delete"></ControlStyle>
                    </asp:CommandField>
                   
        <asp:TemplateField HeaderText="Image">
            <ItemTemplate>
                <img src='<%# Eval("img") %>' 
                    alt="Package Image" class="package-image" 
                    style="width: 80px; height: 80px; object-fit: cover; border-radius: 8px; border: 2px solid #FFD700; padding: 2px; background-color: white;" />
            </ItemTemplate>
        </asp:TemplateField>

        <asp:BoundField DataField="name" HeaderText="Name" />

        <asp:BoundField DataField="price" HeaderText="Price" />

        <asp:TemplateField HeaderText="Is Active">
            <ItemTemplate>
            <label class="switch">
                <asp:CheckBox ID="chkIsActive" runat="server"
                    Checked='<%# Convert.ToBoolean(Eval("is_active")) %>' AutoPostBack="true"
                    OnCheckedChanged="chkIsActive_CheckedChanged" />
                                <span class="slider round"></span>
                            </label>
            </ItemTemplate>
        </asp:TemplateField>

    </Columns>
</asp:GridView>
</form>   
    

    <style type="text/css">
  body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
}

.container {
    width: 95%;
    margin: 20px auto;
    background: #161b22;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

h2, h3 {
    text-align: left;
    margin-bottom: 20px;
}

.form-container {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
}
.image-upload {
    width: 30%;
    border: 2px dashed #ffc107; /* Yellow border */
    text-align: center;
    padding: 20px;
    border-radius: 10px;
    background: #161b22; /* Dark background like your form */
    color: white;
    position: relative;
    cursor: pointer;
    transition: all 0.3s ease-in-out;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
}

/* Hover Effect */
.image-upload:hover {
    border-color: #ffdd57; /* Lighter yellow on hover */
    background: #1e252f; /* Slightly lighter dark shade */
}

/* Hide the default file input */
.image-upload input[type="file"] {
    opacity: 0;
    width: 100%;
    height: 100%;
    position: absolute;
    top: 0;
    left: 0;
    cursor: pointer;
}

/* Image Preview Box */
.image-upload img {
    width: 100%;
    max-height: 150px;
    object-fit: contain;
    margin-bottom: 10px;
    border-radius: 8px;
    background: #fff; /* White background */
    padding: 8px;
    display: none; /* Initially hidden */
    border: 2px solid #ffc107; /* Yellow border for visibility */
    box-shadow: 0px 0px 8px rgba(255, 193, 7, 0.5); /* Soft glow effect */
}

/* Drop Text */
.image-upload p {
    font-size: 14px;
    color: #bbb; /* Slightly lighter gray */
    margin-top: 10px;
}

/* Upload Button */
.image-upload label {
    display: block;
    background: #ffc107;
    color: black;
    padding: 10px 15px;
    border-radius: 5px;
    cursor: pointer;
    font-weight: bold;
    margin-top: 10px;
    transition: background 0.3s ease-in-out;
}

.image-upload label:hover {
    background: #ffdd57;
}

.form-fields {
    width: 65%;
}

.row {
    display: flex;
    justify-content: space-between;
    gap: 15px;
    margin-bottom: 10px;
}

.column {
    width: 30%;
}

.input-field {
    width: 100%;
    padding: 8px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

.switch {
    position: relative;
    display: inline-block;
    width: 40px;
    height: 20px;
}

.switch input {
    opacity: 0;
    width: 0;
    height: 0;
}

.slider {
    position: absolute;
    cursor: pointer;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background-color: #ccc;
    transition: .4s;
    border-radius: 20px;
}

.slider:before {
    position: absolute;
    content: "";
    height: 14px;
    width: 14px;
    left: 3px;
    bottom: 3px;
    background-color: white;
    transition: .4s;
    border-radius: 50%;
}

input:checked + .slider {
    background-color: #4CAF50;
}

input:checked + .slider:before {
    transform: translateX(20px);
}

.btn-add {
    background-color: #28a745;
    color: white;
    padding: 10px 20px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

.btn-add:hover {
    background-color: #218838;
}
/* GridView Table Styling */
.table {
    width: 100%;
    border-collapse: collapse;
    background-color: #1a1a1a; /* Dark background */
    color: #fff; /* White text */
    text-align: left;
}

/* Table Headers */
.table th {
    background-color: #ffcc00; /* Yellow header */
    color: #000; /* Black text */
    padding: 10px;
}

/* Table Cells */
.table td {
    padding: 10px;
    border-bottom: 1px solid #444; /* Grey border */
    color: white;
}

/* Fix Image Column */
.table img {
    width: 80px;
    height: 80px;
    border-radius: 8px;
    object-fit: cover;
    border: 1px solid #ddd;
    background-color: white;
}

/* Checkbox Styling */
.rounded-checkbox {
    width: 18px;
    height: 18px;
    border-radius: 50%;
    appearance: none;
    border: 2px solid #28a745;
    background-color: white;
    cursor: pointer;
}

.rounded-checkbox:checked {
    background-color: #28a745;
}

/* Make Text Readable */
.table td, .table th {
    font-size: 14px;
}

/* Edit & Delete Buttons */
        .btn {
            padding: 6px 12px;
            border: none;
            cursor: pointer;
            border-radius: 4px;
            color: white;
        }

        .btn-edit {
            background-color: #007bff;
        }

        .btn-delete {
            background-color: #dc3545;
        }

        .btn-edit:hover, .btn-delete:hover {
            opacity: 0.8;
        }
        
        .package-image {
    width: 100px; 
    height: 100px; 
    object-fit: cover; 
    display: block;
    margin: auto; /* Center the image */
    border-radius: 8px; 
    border: 2px solid #FFD700; /* Golden border */
    padding: 2px; 
    background-color: white;
    box-shadow: 0px 0px 5px rgba(255, 215, 0, 0.5); /* Light glow effect */
}


    </style>
</asp:Content>


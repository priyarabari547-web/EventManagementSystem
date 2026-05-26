<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="manageuser.aspx.cs" Inherits="manageuser" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">

 <style>
        /* Page Container */
        .card {
            width: 90%;
            margin: auto;
            background: #161b22;
            padding: 20px;
            border-radius: 8px;
            color: white;
        }

        /* Page Title */
        h2 {
            color: #ffb700;
            text-align: center;
            font-size: 24px;
        }

        /* GridView Table */
        .styled-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
            background: #0d1117;
            color: white;
        }

        .styled-table th {
            background: #ffb700;
            color: black;
            padding: 10px;
            text-align: left;
        }

        .styled-table td {
            padding: 10px;
            border-bottom: 1px solid #30363d;
        }

        .styled-table tr:nth-child(even) {
            background: #161b22;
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

        /* Pager */
        .pager {
            text-align: center;
            margin-top: 10px;
        }

        .pager a {
            color: #ffb700;
            padding: 5px 10px;
            text-decoration: none;
            border-radius: 4px;
        }

        .pager span {
            color: white;
            padding: 5px 10px;
            font-weight: bold;
            border-radius: 4px;
            background: #ffb700;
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

    </style>

    <form id="Form1" runat="server">
        <div class="card">
            <h2>Manage Users</h2>

            <asp:GridView ID="gvUsers" runat="server" CssClass="styled-table" AutoGenerateColumns="False"
                DataKeyNames="User_id" OnRowEditing="gvUsers_RowEditing" OnRowUpdating="gvUsers_RowUpdating"
                OnRowCancelingEdit="gvUsers_RowCancelingEdit" OnRowDeleting="gvUsers_RowDeleting"
                AllowPaging="True" PageSize="5" OnPageIndexChanging="gvUsers_PageIndexChanging">

                <Columns>

                    <asp:CommandField ShowEditButton="True" ButtonType="Button" EditText="Edit" 
                        UpdateText="Update" CancelText="Cancel" ControlStyle-CssClass="btn btn-edit" 
                        HeaderText="Update" >
<ControlStyle CssClass="btn btn-edit"></ControlStyle>
                    </asp:CommandField>
                    <asp:CommandField ShowDeleteButton="True" ButtonType="Button" 
                        DeleteText="Delete" ControlStyle-CssClass="btn btn-delete" HeaderText="Delete" >
<ControlStyle CssClass="btn btn-delete"></ControlStyle>
                    </asp:CommandField>
                    <asp:BoundField DataField="User_id" HeaderText="ID" ReadOnly="True" />
                    <asp:BoundField DataField="Email_id" HeaderText="Email" ReadOnly="True" />

                    <asp:TemplateField HeaderText="Phone">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtPhone" runat="server" Text='<%# Bind("contact_no") %>' CssClass="input-field"></asp:TextBox>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <%# Eval("contact_no") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="City">
                        <EditItemTemplate>
                            <asp:TextBox ID="txtCity" runat="server" Text='<%# Bind("city") %>' CssClass="input-field"></asp:TextBox>
                        </EditItemTemplate>
                        <ItemTemplate>
                            <%# Eval("city") %>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="Reg_date" HeaderText="Registered Date" ReadOnly="True" />

                    <asp:TemplateField HeaderText="Status">
    <ItemTemplate>
        <label class="switch">
               <asp:CheckBox ID="chkIsActive" runat="server"
    Checked='<%# !Convert.IsDBNull(Eval("IsActive")) && Convert.ToBoolean(Eval("IsActive")) %>'
    AutoPostBack="true"
    OnCheckedChanged="chkIsActive_CheckedChanged" />
                                <span class="slider round"></span>
                            </label>
    </ItemTemplate>
</asp:TemplateField>

                </Columns>

                <PagerStyle CssClass="pager" />
            </asp:GridView>
        </div>
    </form>
</asp:Content>


<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="manageevents.aspx.cs" Inherits="manageevents" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">
     <link rel="stylesheet" type="text/css" href="admin.css">
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #121212;
            color: white;
        }
        .container {
            width: 90%;
            margin: 20px auto;
            background: #1e1e1e;
            padding: 20px;
            box-shadow: 0px 0px 10px rgba(255, 255, 255, 0.1);
            border-radius: 8px;
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #ffcc00;
        }
        .search-bar {
            text-align: right;
            margin-bottom: 10px;
        }
        .search-bar input {
            padding: 8px;
            width: 250px;
            border: 1px solid #ffcc00;
            border-radius: 5px;
            background: #333;
            color: white;
        }
        .gridview {
            width: 100%;
            border-collapse: collapse;
            background: #222;
        }
        .gridview th, .gridview td {
            border: 1px solid #444;
            padding: 10px;
            text-align: left;
            color: white;
        }
        .gridview th {
            background-color: #ffcc00;
            color: black;
        }
        .actions {
            text-align: center;
        }
        .edit-btn, .delete-btn {
            padding: 6px 12px;
            border: none;
            cursor: pointer;
            border-radius: 4px;
            color: white;
            transition: 0.3s;
        }
        .edit-btn {
            background-color: #007bff;
        }
        .edit-btn:hover {
            background-color: #0056b3;
        }
        .delete-btn {
            background-color: #dc3545;
        }
        .delete-btn:hover {
            background-color: #a71d2a;
        }
    </style>
    <form runat=server>
    <div class="container">
        <h2>Manage Events</h2>
        
        <div class="search-bar">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-bar" placeholder="Search events..." AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
        </div>
        
        <asp:GridView ID="GridViewEvents" runat="server" CssClass="gridview" 
            AutoGenerateColumns="False" DataKeyNames="event_id" 
            OnRowEditing="GridViewEvents_RowEditing" 
            OnRowDeleting="GridViewEvents_RowDeleting">
            <Columns>
                <asp:BoundField DataField="event_id" HeaderText="Event ID" ReadOnly="True" />
                <asp:BoundField DataField="event_name" HeaderText="Event Name" />
                <asp:BoundField DataField="event_type" HeaderText="Event Type" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnEdit" runat="server" CssClass="edit-btn" CommandName="Edit" Text="Edit" />
                        <asp:Button ID="btnDelete" runat="server" CssClass="delete-btn" CommandName="Delete" Text="Delete" OnClientClick="return confirm('Are you sure you want to delete this event?');" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
    </form>
</asp:Content>


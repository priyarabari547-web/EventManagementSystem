<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="managefeedback.aspx.cs" Inherits="managefeedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">

    <style>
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
        .delete-btn {
            padding: 6px 12px;
            border: none;
            cursor: pointer;
            border-radius: 4px;
            color: white;
            background-color: #dc3545;
            transition: 0.3s;
        }
        .delete-btn:hover {
            background-color: #a71d2a;
        }
    </style>
<form runat=server>
    <div class="container">
        <h2>Manage Feedback</h2>
        <div class="search-bar">
            <asp:TextBox ID="txtSearch" runat="server" placeholder="Search by User ID or Event ID" AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
        </div>
        <asp:GridView ID="gvFeedback" runat="server" AutoGenerateColumns="False" CssClass="gridview">
            <Columns>
                <asp:BoundField DataField="feedback_id" HeaderText="Feedback ID" />
                <asp:BoundField DataField="User_id" HeaderText="User ID" />
                <asp:BoundField DataField="event_id" HeaderText="Event ID" />
                <asp:BoundField DataField="rating" HeaderText="Rating" />
                <asp:BoundField DataField="comments" HeaderText="Comments" />
                <asp:BoundField DataField="feedback_date" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="delete-btn" CommandArgument='<%# Eval("feedback_id") %>' OnClick="btnDelete_Click" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
    </form>
</asp:Content>


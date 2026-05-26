<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="managepayments.aspx.cs" Inherits="managepayments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">
 <div class="container">
 <form runat=server>
        <h2>Manage Payments</h2>
        
        <!-- Search Bar -->
        <div class="search-bar">
            <asp:TextBox ID="txtSearch" runat="server" Placeholder="Search by User or Booking ID" AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"></asp:TextBox>
        </div>
        
        <!-- Payments Table -->
        <asp:GridView ID="gvPayments" runat="server" CssClass="gridview" 
            AutoGenerateColumns="False" DataKeyNames="payment_id"> 
            <Columns>
                <asp:BoundField DataField="payment_id" HeaderText="Payment ID" />
                <asp:BoundField DataField="User_id" HeaderText="User ID" />
                <asp:BoundField DataField="Booking_id" HeaderText="Booking ID" />
                <asp:BoundField DataField="Amount" HeaderText="Amount" DataFormatString="{0:C}" />
                <asp:BoundField DataField="Payment_Date" HeaderText="Payment Date" DataFormatString="{0:dd-MM-yyyy}" />
                <asp:BoundField DataField="Payment_Status" HeaderText="Status" />
                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnDelete" runat="server" CssClass="delete-btn" Text="Delete" CommandName="Delete" CommandArgument='<%# Eval("payment_id") %>' OnClick="btnDelete_Click" OnClientClick="return confirm('Are you sure you want to delete this payment?');"/>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
    </form>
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
</asp:Content>









<%@ Page Title="" Language="C#" MasterPageFile="~/admin.master" AutoEventWireup="true" CodeFile="managebookings.aspx.cs" Inherits="managebookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">
<style>
        body {
            background-color: #1e1e1e;
            color: #fff;
            font-family: Arial, sans-serif;
        }
        .container {
            width: 90%;
            margin: 20px auto;
            padding: 20px;
            background: #2c2c2c;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.5);
        }
        h2 {
            text-align: center;
            color: #f4b400;
        }
        .search-box {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #f4b400;
            border-radius: 5px;
            background: #333;
            color: #fff;
        }
        .gridview {
            width: 100%;
            border-collapse: collapse;
        }
        .gridview th, .gridview td {
            padding: 10px;
            border: 1px solid #555;
            text-align: left;
        }
        .gridview th {
            background: #f4b400;
            color: #000;
        }
        .gridview tr:nth-child(even) {
            background: #3a3a3a;
        }
        .gridview tr:nth-child(odd) {
            background: #2c2c2c;
        }
        .gridview input, .gridview select {
            width: 100%;
            padding: 5px;
            background: #333;
            color: #fff;
            border: 1px solid #f4b400;
            border-radius: 5px;
        }
        .gridview button {
            background: #f4b400;
            color: #000;
            border: none;
            padding: 5px 10px;
            cursor: pointer;
            border-radius: 5px;
        }
        .gridview button:hover {
            background: #e09e00;
        }
    </style>

      <form id="form1" runat="server">
        <div class="container">
            <h2>Manage Bookings</h2>
            <asp:TextBox ID="txtSearch" runat="server" CssClass="search-box" AutoPostBack="true" OnTextChanged="txtSearch_TextChanged" Placeholder="Search by Event Name..."></asp:TextBox>
            
            <asp:GridView ID="GridViewBookings" runat="server" CssClass="gridview" AutoGenerateColumns="False" DataKeyNames="booking_id"
                OnRowEditing="GridViewBookings_RowEditing" OnRowUpdating="GridViewBookings_RowUpdating" 
                OnRowCancelingEdit="GridViewBookings_RowCancelingEdit">
                <Columns>
                    <asp:BoundField DataField="booking_id" HeaderText="Booking ID" ReadOnly="True" />
                    <asp:BoundField DataField="ename" HeaderText="Event Name" ReadOnly="True" />
                    <asp:BoundField DataField="booking_date" HeaderText="Booking Date" ReadOnly="True" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="event_date" HeaderText="Event Date" ReadOnly="True" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="total_amount" HeaderText="Total Amount" ReadOnly="True" />
                    <asp:BoundField DataField="advance_amount" HeaderText="Advance Paid" ReadOnly="True" />
                    <asp:BoundField DataField="remaining_amount" HeaderText="Remaining Amount" ReadOnly="True" />
                    
                    <asp:TemplateField HeaderText="Booking Status">
                        <ItemTemplate>
                            <asp:Label ID="lblBookingStatus" runat="server" Text='<%# Eval("booking_status") %>'></asp:Label>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlBookingStatus" runat="server">
                                <asp:ListItem>Pending</asp:ListItem>
                                <asp:ListItem>Confirmed</asp:ListItem>
                                <asp:ListItem>Canceled</asp:ListItem>
                            </asp:DropDownList>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:TemplateField HeaderText="Payment Status">
                        <ItemTemplate>
                            <asp:Label ID="lblPaymentStatus" runat="server" Text='<%# Eval("payment_status") %>'></asp:Label>
                        </ItemTemplate>
                        <EditItemTemplate>
                            <asp:DropDownList ID="ddlPaymentStatus" runat="server">
                                <asp:ListItem>Pending</asp:ListItem>
                                <asp:ListItem>Advance Paid</asp:ListItem>
                                <asp:ListItem>Paid</asp:ListItem>
                            </asp:DropDownList>
                        </EditItemTemplate>
                    </asp:TemplateField>
                    
                    <asp:CommandField ShowEditButton="True" ButtonType="Button" />
                </Columns>
            </asp:GridView>
        </div>
    </form>

</asp:Content>


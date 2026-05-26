<%@ Page Language="C#" AutoEventWireup="true" CodeFile="admin.aspx.cs" Inherits="admin" MasterPageFile="admin.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<style type="text/css">
.dashboard {
    padding: 20px;
}

.stats {
    display: flex;
    justify-content: space-between;
    gap: 15px;
}

.stat-box {
    background: rgba(255, 255, 255, 0.1);
    padding: 20px;
    border-radius: 8px;
    text-align: center;
    flex: 1;
}

.stat-box h3 {
    font-size: 24px;
    color: #f8b400;
}

.stat-box p {
    font-size: 16px;
    color: #ddd;
}

.data-tables {
    margin-top: 30px;
}

h2 {
    margin-bottom: 10px;
    font-size: 22px;
    color: #f8b400;
}

.table {
    width: 100%;
    border-collapse: collapse;
    background: rgba(0, 0, 0, 0.8);
    color: white;
    border-radius: 8px;
    overflow: hidden;
}

.table th, .table td {
    padding: 10px;
    text-align: left;
    border-bottom: 1px solid rgba(255, 255, 255, 0.2);
}

.table th {
    background: #f8b400;
    color: black;
}

.table tr:hover {
    background: rgba(255, 255, 255, 0.1);
}

</style>

    <form runat="server">
    <div class="dashboard">
        <div class="stats">
            <div class="stat-box">
                <h3><asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label></h3>
                <p>Total Users</p>
            </div>
            <div class="stat-box">
                <h3><asp:Label ID="lblTotalEvents" runat="server" Text="0"></asp:Label></h3>
                <p>Total Events</p>
            </div>
            <div class="stat-box">
                <h3><asp:Label ID="lblTotalPackages" runat="server" Text="0"></asp:Label></h3>
                <p>Total Packages</p>
            </div>
            <div class="stat-box">
                <h3><asp:Label ID="LblTotalBookings" runat="server" Text="0"></asp:Label></h3>
                <p>Total Bookings</p>
            </div>
            <div class="stat-box">
                <h3><asp:Label ID="lblTotalPayments" runat="server" Text="0"></asp:Label></h3>
                <p>Total Payments</p>
            </div>
        </div>
       
        <div class="data-tables">
            <h2>Recent Users</h2>
            <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" CssClass="table">
                <Columns>
                    <asp:BoundField DataField="User_id" HeaderText="ID" />
                    <asp:BoundField DataField="Email_id" HeaderText="Email" />
                    <asp:BoundField DataField="contact_no" HeaderText="Contact" />
                    <asp:BoundField DataField="city" HeaderText="City" />
                    <asp:BoundField DataField="Reg_date" HeaderText="Registered Date" />
                </Columns>
            </asp:GridView>

            <h2>Upcoming Events</h2>
            <asp:GridView ID="gvEvents" runat="server" AutoGenerateColumns="False" CssClass="table">
                <Columns>
                    <asp:BoundField DataField="event_id" HeaderText="ID" />
                    <asp:BoundField DataField="event_name" HeaderText="Event Name" />
                    <asp:BoundField DataField="event_type" HeaderText="Type" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
    </form>
</asp:Content>

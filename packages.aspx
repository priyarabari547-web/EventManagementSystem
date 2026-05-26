<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="packages.aspx.cs" Inherits="packages" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
        body {
            font-family: Arial, sans-serif;
            background-color: #0a0a23;
            color: white;
            text-align: center;
        }

        .packages-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-top: 50px;
        }

        .package-card {
           
            background: rgba(0, 0, 0, 0.7);
            border-radius: 15px;
            padding: 20px;
            width: 300px;
            text-align: center;
            box-shadow: 0 4px 8px rgba(255, 255, 255, 0.2);
            transition: 0.3s;
        }

        .package-card:hover {
            transform: scale(1.05);
        }

        .package-img {
            width: 100%;
            height: 180px;
            object-fit: cover;
            border-radius: 10px;
        }

        .package-title {
            font-size: 20px;
            font-weight: bold;
            margin-top: 10px;
        }

        .package-desc {
            font-size: 14px;
            margin: 10px 0;
        }

        .package-price {
            font-size: 18px;
            color: #00ffcc;
            font-weight: bold;
        }

        .book-btn {
            background-color: #00ccff;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        .book-btn:hover {
            background-color: #0099cc;
        }
         .filter-container {
        margin: 20px;
        display: flex;
        justify-content: center;
        gap: 20px;
    }
    .filter-container select, .filter-container input, .filter-container button {
        padding: 8px;
        font-size: 16px;
        border-radius: 5px;
        border: none;
    }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<form id="form1" runat="server">
        <h1>Explore Our Event Packages</h1>
        <div class="filter-container">
        <asp:DropDownList ID="ddlFilter" runat="server">
    <asp:ListItem Text="All Packages" Value="0"></asp:ListItem>
    <asp:ListItem Text="Wedding" Value="25"></asp:ListItem>
    <asp:ListItem Text="Engagement" Value="31"></asp:ListItem>
    <asp:ListItem Text="Birthday" Value="28"></asp:ListItem>
    <asp:ListItem Text="Concert" Value="29"></asp:ListItem>
    <asp:ListItem Text="Corporate" Value="26"></asp:ListItem>
    <asp:ListItem Text="Cultural" Value="33"></asp:ListItem>
</asp:DropDownList>

        <asp:Button ID="btnFilter" runat="server" CssClass="filter-btn" Text="Apply Filter" OnClick="ApplyFilter" />
    </div>

        <div class="packages-container">
            <asp:Repeater ID="rptPackages" runat="server">
                <ItemTemplate>
                    <div class="package-card">
                        <img src='<%# Eval("img") %>' alt="Package Image" class="package-img" />
                        <div class="package-title"><%# Eval("name") %></div>
                        <div class="package-desc"><%# Eval("description") %></div>
                        <div class="package-desc">Maximum People:<%# Eval("maxpeople") %></div>

                        <div class="package-price">₹<%# Eval("price") %></div>
                    <asp:Button ID="btnBookNow" runat="server" CssClass="book-btn" Text="Book Now" CommandArgument='<%# Eval("package_id") %>' OnClick="BookNow_Click" />
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                SelectCommand="SELECT * FROM [packages]"></asp:SqlDataSource>
        </div>
         <asp:Label ID="lblMessage" runat="server" Text="More packages coming soon..." ForeColor="Yellow" Visible="false" Font-Size="18px"></asp:Label>
    </form>
</asp:Content>


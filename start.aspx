<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="start.aspx.cs" Inherits="_Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
 .hero {
            text-align: center;
            padding: 100px 20px;
            
        }
        .hero h1 {
            font-size: 48px;
            margin-bottom: 20px;
        }
        .hero p {
            font-size: 20px;
            margin-bottom: 30px;
        }
        .hero .btn {
            background: linear-gradient(to right, #FF5722, #FFC107);
            color: #fff;
            padding: 15px 30px;
            font-size: 18px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
        }
        .hero .btn:hover {
            background: #FF7043;
        }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<form runat="server">
<div class="hero">
            <h1>Welcome to Event Management System</h1>
            <p>Your one-stop solution for planning, booking, and managing amazing events!</p>
            <asp:Button ID="Button1" runat="server" Text="Book New Event" class="btn" 
                onclick="Button1_Click" OnClientClick="alert('Please select a package before booking your event.'); window.location.href='packages.aspx'; return false;"/>
        </div>
        </form>
</asp:Content>


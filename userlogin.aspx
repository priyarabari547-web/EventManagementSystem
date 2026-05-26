<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="userlogin.aspx.cs" Inherits="login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<link href="login.css" rel="stylesheet" />

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<form runat="server">
  <div class="login-container">
        <h2>User Login</h2>
        
        <!-- User ID Field -->
        <div class="form-group">
            <label for="txtEmail">Email ID:</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input" 
                placeholder="Enter your Email ID"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
        ErrorMessage="Email is required." ForeColor="Red" Display="Dynamic" />
    
              <asp:RegularExpressionValidator ID="revEmail" runat="server" 
        ControlToValidate="txtEmail" 
        ValidationExpression="^[\w-]+(\.[\w-]+)*@([\w-]+\.)+[a-zA-Z]{2,7}$" 
        ForeColor="Red" 
        ErrorMessage="Please enter a valid email address" />
        </div>
        
        <!-- Password Field -->
        <div class="form-group">
            <label for="txtPassword">Password:</label>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="input" TextMode="Password" placeholder="Enter your Password"></asp:TextBox>
      <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
        ErrorMessage="Password is required." ForeColor="Red" Display="Dynamic" />
    <asp:RegularExpressionValidator ID="revPassword" runat="server" 
        ControlToValidate="txtPassword" 
        ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$" 
        ForeColor="Red" 
        ErrorMessage="Password must have at least 8 characters, one uppercase, one lowercase, one number, and one special character (@$!%*?&)" />
        </div>
        
        <div class="form-group">
    <label for="ddlRole">Login As:</label>
    <asp:DropDownList ID="ddlRole" runat="server" CssClass="input-dropdown">
        <asp:ListItem Value="user">User</asp:ListItem>
        <asp:ListItem Value="admin">Admin</asp:ListItem>
    </asp:DropDownList>
</div>


        <!-- Login Button -->
        <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click" />
        
        <!-- Footer Links -->
        <div class="footer-links">
            <a href="ForgotPassword.aspx">Forgot Password?</a>
            <br />
            <a href="registration.aspx">Create an Account</a>
        </div>
    </div>
</form>
</asp:Content>


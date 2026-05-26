<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="forgotpassword.aspx.cs" Inherits="forgotpassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
 <link href="forgot.css" rel="stylesheet" type="text/css" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<div class="container">

             <div class="page-container">
        <form id="Form1" runat="server">
            <div class="forgot-password-container">
                <h2>Forgot Password</h2>

               
                <!-- Email Field -->
                <div class="form-group">
                    <label for="txtEmail">Email</label>
                    <asp:TextBox runat="server" ID="txtEmail" CssClass="input-box" placeholder="Enter your email" Required="true"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtEmail" InitialValue="" ErrorMessage="Email is required" ForeColor="Red" />
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtEmail" ValidationExpression="^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$" ErrorMessage="Invalid email format" ForeColor="Red" />
                </div>

                <!-- New Password Field -->
                <div class="form-group">
                    <label for="txtNewPassword">New Password</label>
                    <asp:TextBox runat="server" ID="txtNewPassword" TextMode="Password" CssClass="input-box" placeholder="Enter new password" Required="true"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtNewPassword" InitialValue="" ErrorMessage="New Password is required" ForeColor="Red" />
                </div>

                <!-- Confirm Password Field -->
                <div class="form-group">
                    <label for="txtConfirmPassword">Confirm Password</label>
                    <asp:TextBox runat="server" ID="txtConfirmPassword" TextMode="Password" CssClass="input-box" placeholder="Confirm new password" Required="true"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtConfirmPassword" InitialValue="" ErrorMessage="Confirm Password is required" ForeColor="Red" />
                    <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtNewPassword" ErrorMessage="Passwords do not match" ForeColor="Red" />
                </div>

                <!-- Submit Button -->
                <asp:Button runat="server" ID="btnSubmit" Text="Reset Password" CssClass="btn" OnClick="btnSubmit_Click" />

                <!-- Display message after form submission -->
                <div>
                    <asp:Label runat="server" ID="lblMessage" CssClass="message"></asp:Label>
                    <asp:Label runat="server" ID="lblSuccessMessage" CssClass="success-message"></asp:Label>
                </div>
                <div class="footer-links">
                <a href="userlogin.aspx">Back to Login</a>
                </div>
            </div>
        </form>
    </div>
        
    </div>
</asp:Content>


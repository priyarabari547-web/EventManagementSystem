<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="registration.aspx.cs" Inherits="registration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
<style type="text/css">
         
      
       /* Page Container: Centers the registration form between header and footer */
.page-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    min-height: calc(100vh - 150px); /* Adjust height minus header/footer */
    padding: 20px;
    box-sizing: border-box;
}

/* Registration Form Container */
.registration-container {
    background: rgba(0, 0, 0, 0.7); /* Dark semi-transparent background */
    padding: 30px 25px;
    border-radius: 15px;
    box-shadow: 0 8px 15px rgba(0, 0, 0, 0.5); /* Shadow for depth */
    text-align: center;
    max-width: 400px;
    width: 100%;
}

.registration-container h2 {
    font-size: 28px;
    color: #fff;
    margin-bottom: 20px;
    text-transform: uppercase;
    font-weight: bold;
    letter-spacing: 1.2px;
}

.form-group {
    margin-bottom: 20px;
    text-align: left;
}

.form-group label {
    font-size: 14px;
    font-weight: bold;
    color: #ddd;
    margin-bottom: 8px;
    display: block;
}

.form-group input[type="text"],
.form-group input[type="email"],
.form-group input[type="password"] {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 5px;
    background: rgba(255, 255, 255, 0.2); /* Transparent input fields */
    color: #fff;
    font-size: 14px;
    outline: none;
    transition: all 0.3s ease-in-out;
}

.form-group input[type="text"]:focus,
.form-group input[type="email"]:focus,
.form-group input[type="password"]:focus {
    background: rgba(255, 255, 255, 0.4);
    border: 1px solid #6a11cb; /* Purple border on focus */
    box-shadow: 0 0 8px #6a11cb; /* Glowing effect */
}

.btn {
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #6a11cb, #2575fc); /* Gradient button */
    color: #fff;
    font-size: 16px;
    font-weight: bold;
    border: none;
    border-radius: 5px;
    text-transform: uppercase;
    transition: all 0.3s ease-in-out;
    cursor: pointer;
}

.btn:hover {
    background: linear-gradient(135deg, #2575fc, #6a11cb); /* Reverse gradient on hover */
    box-shadow: 0 4px 10px rgba(42, 139, 242, 0.6); /* Glowing button effect */
}

.footer-links {
    margin-top: 15px;
}

.footer-links a {
    color: #9dc6ff; /* Light blue links */
    text-decoration: none;
    font-size: 14px;
    transition: color 0.3s ease-in-out;
}

.footer-links a:hover {
    color: #fff; /* White link on hover */
    text-decoration: underline;
}

</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
   <form id="form1" runat="server">
        <div class="page-container">
            <div class="registration-container">
                <h2>Register</h2>

               <!-- Name Field -->
<div class="form-group">
    <label for="txtName">Name</label>
    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" Placeholder="Enter your name"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" 
        ErrorMessage="Name is required." ForeColor="#FFFF66" Display="Dynamic" />
</div>

<!-- Email Field -->
<div class="form-group">
    <label for="txtEmail">Email ID</label>
    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="Enter your email"></asp:TextBox>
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
    <label for="txtPassword">Password</label>
    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" Placeholder="Enter your password" TextMode="Password"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
        ErrorMessage="Password is required." ForeColor="Red" Display="Dynamic" />
   <asp:RegularExpressionValidator ID="revPassword" runat="server" 
        ControlToValidate="txtPassword" 
        ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$" 
        ForeColor="Red" 
        ErrorMessage="Password must have at least 8 characters, one uppercase, one lowercase, one number, and one special character (@$!%*?&)" />
    
</div>

<!-- Address Field -->
<div class="form-group">
    <label for="txtAddress">Address</label>
    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" Placeholder="Enter your address"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtAddress" 
        ErrorMessage="Address is required." ForeColor="Red" Display="Dynamic" />
</div>

<!-- City Field -->
<div class="form-group">
    <label for="txtCity">City</label>
    <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" Placeholder="Enter your city"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" 
        ErrorMessage="City is required." ForeColor="Red" Display="Dynamic" />
</div>

<!-- State Field -->
<div class="form-group">
    <label for="txtState">State</label>
    <asp:TextBox ID="txtState" runat="server" CssClass="form-control" Placeholder="Enter your state"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="txtState" 
        ErrorMessage="State is required." ForeColor="Red" Display="Dynamic" />
</div>

<!-- Contact No Field -->
<div class="form-group">
    <label for="txtContact">Contact No</label>
    <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" Placeholder="Enter your contact number"></asp:TextBox>
    <asp:RequiredFieldValidator ID="rfvContact" runat="server" ControlToValidate="txtContact" 
        ErrorMessage="Contact number is required." ForeColor="Red" Display="Dynamic" />
    <asp:RegularExpressionValidator ID="revContact" runat="server" 
        ControlToValidate="txtContact" 
        ValidationExpression="^[0-9]{10}$" 
        ForeColor="Red" 
        ErrorMessage="Contact number must be exactly 10 digits." />
</div>


                <!-- Register Button -->
                <asp:Button ID="btnRegister" runat="server" CssClass="btn" Text="Register" OnClick="btnRegister_Click" />

                <!-- Footer Links -->
                <div class="footer-links">
                    <a href="userlogin.aspx">Already have an account? Login here</a>
                </div>

            </div>
        </div>
    </form>
</asp:Content>


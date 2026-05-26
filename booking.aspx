<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="booking.aspx.cs" Inherits="booking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
 <form id="form1" runat="server">
 <div class="page-container">
        <div class="login-container">
            <h2>Event Booking</h2>

            <div class="form-group">
                <label for="txtEventName">Event Name:</label>
                <asp:TextBox ID="txtEventName" runat="server" CssClass="input-field" required="true"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEventName" runat="server" ControlToValidate="txtEventName"
                ErrorMessage="Event Name is required!" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            

            <div class="form-group">
                <label for="txtEventDate">Event Date:</label>
                <asp:TextBox ID="txtEventDate" runat="server" CssClass="input-field"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEventDate" runat="server" ControlToValidate="txtEventDate"
                ErrorMessage="Event Date is required!" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revEventDate" runat="server" ControlToValidate="txtEventDate"
                ValidationExpression="^(0[1-9]|[12][0-9]|3[01])/(0[1-9]|1[0-2])/\d{4}$"
                ErrorMessage="Enter a valid date (MM/DD/YYYY)!" ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>


            <div class="form-group">
                <label for="txtGuests">Expected No. of Guests:</label>
                <asp:TextBox ID="txtGuests" runat="server" CssClass="input-field"></asp:TextBox>
                 <asp:RequiredFieldValidator ID="rfvGuests" runat="server" ControlToValidate="txtGuests"
                ErrorMessage="Please enter the number of guests!" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revGuests" runat="server" ControlToValidate="txtGuests"
                ValidationExpression="^\d+$" ErrorMessage="Enter a valid number!" ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>

            
            
            <div class="form-group">
                <label for="txtPhone">Phone Number:</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="input-field"></asp:TextBox>
                 <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone"
                ErrorMessage="Phone Number is required!" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="revPhone" runat="server" ControlToValidate="txtPhone"
                ValidationExpression="^[0-9]{10}$" ErrorMessage="Enter a valid 10-digit phone number!"
                ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>

            <div class="form-group">
                <label for="txtNotes">Additional Notes:</label>
                <asp:TextBox ID="txtNotes" runat="server" CssClass="input-field" TextMode="MultiLine"></asp:TextBox>
            </div>

            <asp:Button ID="btnSubmit" runat="server" Text="Book Event" CssClass="btn" OnClick="btnSubmit_Click" />
            <asp:Label ID="Label1" runat="server" Text="Label"></asp:Label>
        </div>
        </div>
    </form>
     <script type="text/javascript">
         // jQuery Datepicker for Date Field
         $(document).ready(function () {
             $("#<%= txtEventDate.ClientID %>").datepicker({
                 dateFormat: 'dd/mm/yy',
                 minDate: 0
             });
         });
 </script>

<style type="text/css">
    body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    background-size: cover;
    height: 100vh;
    color: #fff;
}
.page-container {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    min-height: calc(100vh - 150px); /* Adjust height minus header/footer */
    padding: 20px;
    box-sizing: border-box;
}

.login-container {
    background: rgba(0, 0, 0, 0.7); /* Dark semi-transparent background */
    padding: 30px 25px;
    border-radius: 15px;
    box-shadow: 0 8px 15px rgba(0, 0, 0, 0.5); /* Shadow for depth */
    text-align: center;
    max-width: 400px;
    width: 100%;
}

h2 {
    font-size: 24px;
    font-weight: bold;
    text-transform: uppercase;
}

.form-group {
    margin-bottom: 15px;
    text-align: left;
}

.form-group label {
    font-size: 14px;
    font-weight: bold;
    color: #ddd;
    margin-bottom: 8px;
    display: block;
}

.input-field {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 5px;
    background: rgba(255, 255, 255, 0.2);
    color: #fff;
    font-size: 14px;
    outline: none;
    transition: all 0.3s ease-in-out;
}

.input-field:focus {
    background: rgba(255, 255, 255, 0.4);
    border: 1px solid #6a11cb;
    box-shadow: 0 0 8px #6a11cb;
}

.btn {
    width: 100%;
    padding: 12px;
    background: linear-gradient(135deg, #6a11cb, #2575fc);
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
    background: linear-gradient(135deg, #2575fc, #6a11cb);
    box-shadow: 0 4px 10px rgba(42, 139, 242, 0.6);
}


@media (max-width: 768px) {
    .login-container {
        width: 90%;
    }
}

 
</style>

</asp:Content>


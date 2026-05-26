<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="payments.aspx.cs" Inherits="payments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <form id="form1" runat="server">
        <div class="payment-container">
            <h2>Advance Payment</h2>

            <div class="form-group">
                <label>Cardholder Name</label>
                <asp:TextBox ID="txtName" runat="server" Placeholder="Cardholder Name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName"
                    ErrorMessage="Name is required" ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label>Card Number</label>
                <asp:TextBox ID="txtCardNumber" runat="server" Placeholder="Card Number"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvCard" runat="server" ControlToValidate="txtCardNumber"
                    ErrorMessage="Card Number is required" ForeColor="Red" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="revCard" runat="server" ControlToValidate="txtCardNumber"
                    ErrorMessage="Enter a valid 16-digit card number" ValidationExpression="^\d{16}$"
                    ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label>Expiry Date</label>
                <asp:TextBox ID="txtExpiry" runat="server" Placeholder="MM/YY"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvExpiry" runat="server" ControlToValidate="txtExpiry"
                    ErrorMessage="Expiry Date is required" ForeColor="Red" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="revExpiry" runat="server" ControlToValidate="txtExpiry"
                    ErrorMessage="Enter a valid expiry date (MM/YY)" ValidationExpression="^(0[1-9]|1[0-2])\/\d{2}$"
                    ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label>CVV</label>
                <asp:TextBox ID="txtCVV" runat="server" Placeholder="CVV" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvCVV" runat="server" ControlToValidate="txtCVV"
                    ErrorMessage="CVV is required" ForeColor="Red" Display="Dynamic" />
                <asp:RegularExpressionValidator ID="revCVV" runat="server" ControlToValidate="txtCVV"
                    ErrorMessage="Enter a valid 3 or 4-digit CVV" ValidationExpression="^\d{3,4}$"
                    ForeColor="Red" Display="Dynamic" />
            </div>

            <div class="form-group">
                <label>Advance Amount (20%)</label>
                <asp:TextBox ID="txtAdvanceAmount" runat="server" ReadOnly="true"></asp:TextBox>
            </div>

            <asp:Button ID="btnPay" runat="server" Text="Pay 20% Now" CssClass="pay-btn" OnClick="btnPay_Click" />
        </div>
    </form>
    <script type="text/javascript">
        $(document).ready(function () {
            $("#<%= txtExpiry.ClientID %>").datepicker({
                changeMonth: true,
                changeYear: true,
                showButtonPanel: true,
                dateFormat: 'mm/yy',
                onClose: function (dateText, inst) {
                    var month = $("#ui-datepicker-div .ui-datepicker-month :selected").val();
                    var year = $("#ui-datepicker-div .ui-datepicker-year :selected").val();

                    // Ensure month is always two digits (01, 02, ..., 09, 10, 11, 12)
                    var formattedMonth = ("0" + (parseInt(month) + 1)).slice(-2);
                    var formattedYear = year.substring(2); // Take last two digits of the year

                    $(this).val(formattedMonth + '/' + formattedYear);
                }
            }).focus(function () {
                $(".ui-datepicker-calendar").hide();
                $("#ui-datepicker-div").position({
                    my: "center top",
                    at: "center bottom",
                    of: $(this)
                });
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
        .payment-container {
            width: 400px;
            margin: 120px auto;
            background: rgba(0, 0, 0, 0.7);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 15px;
            padding: 30px 25px;
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.5);
            text-align: center;
        }
        .payment-container h2 {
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
        .form-group input[type="password"] {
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
        .form-group input[type="text"]:focus,
        .form-group input[type="password"]:focus {
            background: rgba(255, 255, 255, 0.4);
            border: 1px solid #6a11cb;
            box-shadow: 0 0 8px #6a11cb;
        }
        .pay-btn {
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
        .pay-btn:hover {
            background: linear-gradient(135deg, #2575fc, #6a11cb);
            box-shadow: 0 4px 10px rgba(42, 139, 242, 0.6);
        }
        @media (max-width: 768px) {
            .payment-container {
                width: 90%;
            }
        }
    </style>
</asp:Content>

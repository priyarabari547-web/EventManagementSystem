<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="mybookings.aspx.cs" Inherits="mybookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<form id="Form1" runat="server">
        <h2 class="page-title">My Bookings</h2>

        <div class="container">
            <asp:Repeater ID="rptBookings" runat="server">
                <ItemTemplate>
                    <div class="booking-card">
                        <div class="booking-details">
                            <h3><%# Eval("event_name") %></h3>
                            <p><strong>Event Name:</strong> <%# Eval("ename") %></p>
                            <p><strong>Event Date:</strong> <%# Eval("event_date", "{0:MMMM dd, yyyy}") %></p>
                            <p><strong>Package:</strong> <%# Eval("name") %></p>
                            <p><strong>Total Amount:</strong> ₹<%# Eval("total_amount") %></p>
                            <p><strong>Booking Status:</strong> 
    <span class="status-badge <%# (Eval("payment_status").ToString() == "Paid" || Eval("payment_status").ToString() == "Partially Paid") ? "status-confirmed" : "status-booking-pending" %>">
        <%# (Eval("payment_status").ToString() == "Paid" || Eval("payment_status").ToString() == "Partially Paid") ? "Confirmed" : "Payment Pending"%>
    </span>
</p>

                 <p><strong>Payment Status:</strong> 
    <span class="status-badge <%# Eval("payment_status").ToString() == "Paid" ? "status-paid" : 
                                  Eval("payment_status").ToString() == "Partially Paid" ? "status-partial" : 
                                  Eval("payment_status").ToString() == "Advance Pending" ? "status-advance" : 
                                  "status-pending" %>">
        <%# Eval("payment_status") %>
    </span>
</p>

                        </div>

                        <div class="card-actions">
                            <button type="button" class="view-details" onclick="openModal('<%# Eval("event_name") %>', '<%# Eval("event_date", "{0:MMMM dd, yyyy}") %>', '<%# Eval("name") %>', '<%# Eval("total_amount") %>', '<%# Eval("booking_status") %>', '<%# Eval("payment_status") %>')">
                                View Details
                            </button>

                            <asp:Button ID="btnCancel" runat="server" CssClass="btn-cancel" Text="Cancel" CommandArgument='<%# Eval("booking_id") %>' OnCommand="CancelBooking_Click" Visible='<%# CanCancel(Eval("event_date")) %>' />
                       <asp:Button ID="btnPayNow" runat="server" CssClass="btn-pay" Text="Make Payment" 
    CommandArgument='<%# Eval("booking_id") %>' 
    OnCommand="MakePayment_Click" 
    Visible='<%# Eval("payment_status").ToString() == "Advance Pending" %>' />

                        </div>

                        <p><strong>Time Left:</strong> <span class="countdown" data-event-date='<%# Eval("event_date", "{0:yyyy-MM-dd}") %>'></span></p>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
         <asp:Button ID="Button1" runat="server" Text="Book New Event" class="btn" 
                onclick="Button1_Click" OnClientClick="alert('Please select a package before booking your event.'); window.location.href='packages.aspx'; return false;"/>
        <!-- Modal for Booking Details -->
        <div id="bookingModal" class="modal">
            <div class="modal-content">
                <span class="close" onclick="closeModal()">&times;</span>
                <h3 id="modal-event-name"></h3>
                <p><strong>Event Date:</strong> <span id="modal-event-date"></span></p>
                <p><strong>Package:</strong> <span id="modal-package"></span></p>
                <p><strong>Total Amount:</strong> ₹<span id="modal-amount"></span></p>
                <p><strong>Booking Status:</strong> <span id="modal-status"></span></p>
                <p><strong>Payment Status:</strong> <span id="modal-payment"></span></p>
            </div>
        </div>
    </form>

    <!-- JavaScript for Modal and Countdown -->
    <script type="text/javascript">
        function openModal(eventName, eventDate, packageName, totalAmount, bookingStatus, paymentStatus) {
            document.getElementById("modal-event-name").innerText = eventName;
            document.getElementById("modal-event-date").innerText = eventDate;
            document.getElementById("modal-package").innerText = packageName;
            document.getElementById("modal-amount").innerText = totalAmount;
            document.getElementById("modal-status").innerText = bookingStatus;
            document.getElementById("modal-payment").innerText = paymentStatus;
            document.getElementById("bookingModal").style.display = "block";
        }

        function closeModal() {
            document.getElementById("bookingModal").style.display = "none";
        }

        function updateCountdowns() {
            let elements = document.querySelectorAll(".countdown");
            elements.forEach(el => {
                let eventDate = new Date(el.getAttribute("data-event-date"));
                let now = new Date();
                let timeLeft = eventDate - now;

                if (timeLeft > 0) {
                    let days = Math.floor(timeLeft / (1000 * 60 * 60 * 24));
                    let hours = Math.floor((timeLeft % (1000 * 60 * 60 * 24)) / (1000 * 60 * 60));
                    el.innerText = `${days}d ${hours}h`;
                } else {
                    el.innerText = "Event Passed";
                }
            });
        }

        setInterval(updateCountdowns, 1000);
        updateCountdowns();
    </script>

    <!-- CSS Styles -->
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            background-color: #0a0a23;
            color: white;
            text-align: center;
        }

        .page-title {
            text-align: center;
            padding-top: 20px;
            font-size: 24px;
        }

        .container {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 20px;
            margin-top: 30px;
        }

        .booking-card {
            background: rgba(0, 0, 0, 0.8);
            border-radius: 15px;
            padding: 20px;
            width: 320px;
            text-align: center;
            box-shadow: 0 4px 8px rgba(255, 255, 255, 0.2);
            transition: transform 0.3s;
        }

        .booking-card:hover {
            transform: scale(1.05);
        }

        .status-badge {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 5px;
            font-weight: bold;
        }

        .status-confirmed { background-color: green; color: white; }
        .status-pending { background-color: orange; color: white; }
        .status-cancelled { background-color: red; color: white; }
 .status-paid {
        background-color: #007bff;
        color: white;
        padding: 5px 10px;
        border-radius: 3px;
    }

    .status-partial {
        background-color: #17a2b8;
        color: white;
        padding: 5px 10px;
        border-radius: 3px;
    }

    .status-advance {
        background-color: #ff9800;
        color: white;
        padding: 5px 10px;
        border-radius: 3px;
    }

    .status-pending {
        background-color: #ff8c00;
        color: white;
        padding: 5px 10px;
        border-radius: 3px;
    }
    .status-booking-pending {
    background-color: #ffcc00; /* Yellow */
    color: black;
    padding: 5px 10px;
    border-radius: 3px;
}

        .card-actions {
            margin-top: 15px;
        }

        .view-details, .btn-cancel {
            padding: 10px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            margin: 5px;
        }

        .view-details { background-color: #007bff; color: black; }
        .view-details:hover { background-color: #0056b3; }

        .btn-cancel { background-color: #e63946; color: white; }
        .btn-cancel:hover { background-color: #c71f33; }

        .btn-pay {
    background-color: #20c997; /* Green to indicate payment action */
    color: white;
    padding: 10px 15px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 14px;
    font-weight: bold;
    transition: background-color 0.3s ease-in-out, transform 0.2s;
    box-shadow: 0 4px 6px rgba(76, 175, 80, 0.3); /* Soft shadow */
}

.btn-pay:hover {
    background-color: #1ca383; /* Slightly darker green on hover */
    transform: scale(1.05);
}

.btn-pay:active {
    background-color: #388E3C; /* Darkest green when clicked */
}

        .modal {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 350px;
            background: white;
            color: black;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(255, 255, 255, 0.2);
        }

        .modal-content {
            position: relative;
            text-align: center;
        }

        .close {
            position: absolute;
            top: 10px;
            right: 15px;
            font-size: 20px;
            cursor: pointer;
        }
        .btn {
            background: linear-gradient(to right, #FF5722, #FFC107);
            color: #fff;
            padding: 15px 30px;
            font-size: 18px;
            border: none;
            border-radius: 25px;
            cursor: pointer;
        }
        .btn:hover {
            background: #FF7043;
        }
    </style>
</asp:Content>

<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="feedback.aspx.cs" Inherits="feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">

<form id="form1" runat="server">
    <div class="feedback-container">
        <h2>Event Feedback</h2>

        <div class="form-group">
            <label for="ddlEvent">Select Event</label>
            <asp:DropDownList ID="ddlEvent" runat="server" CssClass="form-group select"></asp:DropDownList>
        </div>

        <div class="form-group">
            <label>Your Rating</label>
            <asp:Panel ID="Panel1" runat="server">
                <div class="rating">
                    <input type="radio" id="star5" name="rating" value="5" />
                    <label for="star5"><i class="fa-solid fa-star"></i></label>

                    <input type="radio" id="star4" name="rating" value="4" />
                    <label for="star4"><i class="fa-solid fa-star"></i></label>

                    <input type="radio" id="star3" name="rating" value="3" />
                    <label for="star3"><i class="fa-solid fa-star"></i></label>

                    <input type="radio" id="star2" name="rating" value="2" />
                    <label for="star2"><i class="fa-solid fa-star"></i></label>

                    <input type="radio" id="star1" name="rating" value="1" />
                    <label for="star1"><i class="fa-solid fa-star"></i></label>
                </div>
            </asp:Panel>
        </div>

        <div class="form-group">
            <label for="txtComments">Comments</label>
            <asp:TextBox ID="txtComments" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Share your experience..."></asp:TextBox>
        </div>

        <asp:Button ID="btnSubmit" runat="server" Text="Submit Feedback" CssClass="btn-submit" OnClick="SubmitFeedback" />
        <asp:Label ID="lblMessage" runat="server" CssClass="text-success mt-2"></asp:Label>
    </div>
</form>

<style type="text/css">
    body {
        margin: 0;
        font-family: 'Poppins', sans-serif;
        height: 100vh;
        color: #fff;
    }

    .feedback-container {
        width: 400px;
        margin: 100px auto;
        background: rgba(0, 0, 0, 0.7);
        border: 1px solid rgba(255, 255, 255, 0.2);
        border-radius: 15px;
        padding: 30px;
        box-shadow: 0 8px 15px rgba(0, 0, 0, 0.5);
        text-align: center;
    }

    .feedback-container h2 {
        font-size: 26px;
        font-weight: bold;
        text-transform: uppercase;
        letter-spacing: 1px;
        margin-bottom: 20px;
    }

    .form-group {
        text-align: left;
        margin-bottom: 20px;
    }

    .form-group label {
        font-size: 14px;
        font-weight: bold;
        color: #ddd;
        margin-bottom: 8px;
        display: block;
    }

    .form-group select,
    .form-group textarea,
    .form-group input[type="text"] {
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

    .form-group select:focus,
    .form-group textarea:focus,
    .form-group input[type="text"]:focus {
        background: rgba(255, 255, 255, 0.4);
        border: 1px solid #6a11cb;
        box-shadow: 0 0 8px #6a11cb;
    }

    /* Rating Star System */
    .rating {
        display: flex;
        justify-content: center;
        gap: 8px;
        font-size: 32px;
        cursor: pointer;
    }

    .rating input {
        display: none; /* Hide radio buttons */
    }

    .rating label {
        color: rgba(255, 255, 255, 0.5);
        transition: color 0.3s ease-in-out;
    }

    .rating label i {
        font-family: "Font Awesome 6 Free";
        font-weight: 400;
    }

    .rating label:hover i,
    .rating label:hover ~ label i {
        color: gold;
        text-shadow: 0 0 10px rgba(255, 223, 0, 0.8);
    }

    /* Keep stars filled after selection */
    .rating input:checked ~ label i,
    .rating label:hover ~ input:checked ~ label i {
        color: gold;
        font-weight: 900;
    }

    .btn-submit {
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

    .btn-submit:hover {
        background: linear-gradient(135deg, #2575fc, #6a11cb);
        box-shadow: 0 4px 10px rgba(42, 139, 242, 0.6);
    }

    @media (max-width: 768px) {
        .feedback-container {
            width: 90%;
        }
    }
</style>

<script>
    document.addEventListener("DOMContentLoaded", function () {
        let ratingInputs = document.querySelectorAll('.rating input');
        ratingInputs.forEach(input => {
            input.addEventListener('change', function () {
                let labels = document.querySelectorAll('.rating label i');
                labels.forEach(label => label.classList.remove('fa-solid'));
                labels.forEach(label => label.classList.add('fa-regular'));

                let checkedLabel = document.querySelector(`label[for="${this.id}"] i`);
                checkedLabel.classList.remove('fa-regular');
                checkedLabel.classList.add('fa-solid');
            });
        });
    });
</script>

</asp:Content>


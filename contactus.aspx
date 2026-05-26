<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="contactus.aspx.cs" Inherits="contactus" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<style type="text/css">
     /* Page Styling */
.contact-page {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 50px 20px;
    background: url('your-background-image.jpg') no-repeat center center/cover;
    min-height: 100vh;
}

/* Card Layout */
.contact-container {
    display: flex;
    justify-content: center;
    flex-wrap: wrap;
    gap: 20px;
    max-width: 1000px;
}

/* Contact Cards */
.contact-card {
    background: rgba(0, 0, 0, 0.7); /* Dark semi-transparent */
    color: white;
    text-align: center;
    padding: 20px;
    width: 280px;
    border-radius: 12px;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.4);
    transition: transform 0.3s ease-in-out;
}

.contact-card:hover {
    transform: translateY(-5px);
}

/* Icon Styling */
.contact-card i {
    font-size: 40px;
    color: orange; /* Theme color */
    margin-bottom: 10px;
}

/* Text Styling */
.contact-card h3 {
    font-size: 20px;
    margin-bottom: 5px;
}

.contact-card p {
    font-size: 16px;
    opacity: 0.9;
}

/* Google Map Styling */
.map-container {
    margin-top: 30px;
    width: 100%;
    max-width: 800px;
}

.map-container iframe {
    width: 100%;
    height: 350px;
    border: 0;
    border-radius: 10px;
}

    </style>
  <div class="contact-page">
    <h2>Contact Us</h2>

    <div class="contact-container">
        <!-- Address Card -->
        <div class="contact-card">
            <i class="fas fa-map-marker-alt"></i> <!-- Modern Address Icon -->
            <h3>Our Address</h3>
            <p>Anand, Gujarat, India</p>
        </div>

        <!-- Phone Card -->
        <div class="contact-card">
            <i class="fas fa-phone-alt"></i> <!-- Modern Phone Icon -->
            <h3>Call Us</h3>
            <p>+91 12345 67890</p>
        </div>

        <!-- Email Card -->
        <div class="contact-card">
            <i class="fas fa-envelope"></i> <!-- Modern Email Icon -->
            <h3>Email Us</h3>
            <p>info@example.com</p>
        </div>
    </div>

    <!-- Google Map -->
    <div class="map-container">
        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d11990.983762563564!2d72.92709801838683!3d22.564518205732477!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x395e49be97c11d01%3A0x9781c6fef5b02f3!2sAnand%2C%20Gujarat!5e0!3m2!1sen!2sin!4v1619330179631!5m2!1sen!2sin" allowfullscreen="" loading="lazy"></iframe>
    </div>
</div>



</asp:Content>


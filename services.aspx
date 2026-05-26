<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="services.aspx.cs" Inherits="services" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
  <div class="services-wrapper">
        <div class="services-header">
            <h1>Our Services</h1>
            <p>Explore the range of services we offer to make your events memorable and stress-free.</p>
        </div>
        <form runat="server">
        <section class="services-container">
           
           <div class="service-card">
                <h2>Venue Booking</h2>
                <p>Choose from our curated list of premium venues suitable for weddings, corporate events, birthdays, and more. Each venue is equipped with top-notch facilities.</p>
                
            </div>

            <div class="service-card">
                <h2>Decoration Services</h2>
                <p>Transform your event with stunning decorations, including floral arrangements, thematic setups, and customized decor that match your vision perfectly.</p>
                
            </div>

           
            <div class="service-card">
                <h2>Catering Services</h2>
                <p>We provide a variety of cuisines tailored to your preferences, from traditional to modern, ensuring your guests enjoy delicious, high-quality food.</p>
                
            </div>

            
            <div class="service-card">
                <h2>Entertainment</h2>
                <p>From live bands to DJs, we offer entertainment solutions that suit any event mood, ensuring your guests are engaged and entertained throughout the event.</p>
                
            </div>

            <div class="service-card">
                <h2>Photography</h2>
                <p>Capture every moment with our professional photography and videography services. We provide high-quality coverage to preserve your special memories forever.</p>
                
            </div>

            <div class="service-card">
                <h2>Event Planning</h2>
                <p>Let us handle every aspect of your event, from planning to execution. Our expert planners ensure a seamless and stress-free experience for you and your guests.</p>
                
            </div>
            
        </section>
        <div class="button-wrapper">
            <asp:Button ID="Button1" runat="server" Text="See Packages" CssClass="button" PostBackUrl="~/packages.aspx" />
            </div>

        </form>
    </div>

    <style type="text/css">
 /* Services Wrapper */
    .services-wrapper
     {
         padding: 60px 20px;
         max-width: 1200px;
         margin: 0 auto;
         text-align: center;
      }

/* Service Header Styling */
.services-header h1 {
    font-size: 2.5rem;
    color: #fff;
    margin-bottom: 10px;
}

.services-header p {
    font-size: 1.2rem;
    color: #ccc;
    margin-bottom: 40px;
}

/* Service Cards Container (Using Grid) */
.services-container {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 20px;
    margin-bottom: 40px; /* Space between cards and button */
}

/* Individual Service Card Styling */
.service-card {
    background: rgba(0, 0, 0, 0.85);
    color: #fff;
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.3);
    padding: 20px;
    transition: transform 0.3s, box-shadow 0.3s;
}

/* Hover Effect for Service Card */
.service-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.5);
}

/* Button Styling */
.button {
    padding: 10px 20px;
    font-size: 1rem;
    color: #fff;
    background: linear-gradient(45deg, #ff5722, #ff9800);
    border: none;
    border-radius: 50px;
    cursor: pointer;
    transition: background 0.3s;
}

/* Wrapper for Button */
.button-wrapper {
    display: flex;          /* Flexbox for centering */
    justify-content: center; /* Center the button horizontally */
    margin-top: 40px;        /* Add space from the service cards */
}

/* Optional: Button Hover Effect */
.button:hover {
    background: linear-gradient(45deg, #ff9800, #ff5722);
}

    </style>
</asp:Content>


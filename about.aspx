<%@ Page Title="" Language="C#" MasterPageFile="~/site.master" AutoEventWireup="true" CodeFile="about.aspx.cs" Inherits="about" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<style type="text/css">
/* styles.css */

/* General Styling */
body {
    margin: 0;
    font-family: 'Poppins', sans-serif;
    color: #fff;
}

/* About Us Page Container */
.about-container {
    max-width: 800px;
    margin: 50px auto;
    padding: 20px;
    background: rgba(0, 0, 0, 0.7); /* Semi-transparent background */
    border-radius: 15px;
    box-shadow: 0px 8px 20px rgba(0, 0, 0, 0.5);
}

/* Header Styling */
.header {
    text-align: center;
    margin-bottom: 20px;
}
.header h1 {
    font-size: 36px;
    margin: 0;
    color: #FFB703; /* Vibrant text color */
}

/* About Content Section */
.about-content {
    text-align: left;
}

.about-description h2 {
    font-size: 28px;
    margin-bottom: 15px;
    color: #FFD166; /* Accent color */
}

.about-description p {
    font-size: 18px;
    line-height: 1.6;
    margin-bottom: 15px;
}

</style>
<form id="form1" runat="server">
        <div class="about-container">
            <header class="header">
                <h1>About Us</h1>
            </header>
            <section class="about-content">
                <div class="about-description">
                    <h2>Welcome to Event Management System</h2>
                    <p>
                        Welcome to the <b>Event Management System</b>, your one-stop solution for planning, organizing, 
                        and managing events effortlessly. Whether it's a wedding, corporate event, birthday party, or 
                        any other special occasion, we are here to provide tailored services that ensure your event is 
                        a memorable success.
                    </p>
                    <p>
                        Our mission is to deliver exceptional customer satisfaction through professional expertise, 
                        seamless execution, and innovative ideas. We strive to make every event stress-free and 
                        extraordinary for our clients.
                    </p>
                    <p>
                        Explore our services and let us take care of the rest while you enjoy your big day!
                    </p>
                </div>
            </section>
        </div>
    </form>
</asp:Content>


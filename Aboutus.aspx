<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Aboutus.aspx.cs" Inherits="neworder.Aboutus" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About OrderUp</title>
<style>
    /* Universal Reset & Base Styling */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Open Sans', sans-serif;
        background-color: #fdfdfd;
        color: #333;
    }

    .header {
        background-color: #E63946;
        padding: 1.5rem 1rem;
        text-align: center;
        color: #fff;
        font-size: 2rem;
        font-weight: 700;
        letter-spacing: 1px;
    }

    .navbar {
        background-color: #A8D5BA;
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        gap: 1.5rem;
        padding: 1rem;
    }

    .navbar a {
        color: #333;
        text-decoration: none;
        font-weight: 600;
        font-size: 1rem;
        transition: color 0.3s ease;
    }

    .navbar a:hover {
        color: #E63946;
    }

    .banner-image {
        width: 100%;
        max-height: 400px;
        object-fit: cover;
        display: block;
    }

    .footer {
        text-align: center;
        background-color: #eee;
        padding: 1rem;
        font-weight: 600;
        color: #555;
        font-size: 0.9rem;
    }

    @media screen and (max-width: 600px) {
        .header {
            font-size: 1.5rem;
        }

        .navbar {
            flex-direction: column;
            gap: 0.75rem;
        }
    }
</style>
</head>
<body>
    <form id="form1" runat="server">
    <div class="header">OrderUp</div>
    <div class="navbar">
        <a href="Default.aspx">HOME</a>
        <a href="Login.aspx">SIGN IN</a>
        <a href="Register.aspx">SIGN UP</a>
        <a href="Adminlogin.aspx">ADMIN DASHBOARD</a>
        <a href="Aboutus.aspx">ABOUT US</a>
        <a href="Contact.aspx">CONTACT</a>
    </div>

        <div>
            <section style="background-color: #FAFAFA; padding: 2rem 1.5rem; font-family: 'Open Sans', sans-serif; color: #333; line-height: 1.7;">
    <div style="max-width: 900px; margin: 0 auto; border-left: 5px solid #E63946; padding-left: 1.5rem;">
        <h2 style="color: #E63946; font-size: 1.8rem; margin-bottom: 1rem;">🍽️ About Us</h2>
        <p style="margin-bottom: 1rem;">
            <strong>Welcome to OrderUp</strong>, your go-to food delivery web app designed to bring the best local flavours right to your doorstep! We believe that great food should be accessible to everyone, and we're passionate about connecting you with your favourite restaurants and hidden culinary gems in your area.
        </p>
        <p style="margin-bottom: 1rem;">
            At OrderUp, we're more than just a delivery service; we're a community of food lovers dedicated to making your dining experience effortless and enjoyable. Whether you're craving a quick bite, a comforting meal, or a gourmet feast, our app offers a diverse selection of cuisines to satisfy every palate.
        </p>
        <p style="margin-bottom: 1rem;">
            We work closely with local eateries—from beloved mom-and-pop shops to popular dining spots—ensuring you get fresh, delicious food every time.
        </p>
        <p style="margin-bottom: 0;">
            Our mission is simple: to provide a seamless, reliable, and delightful food ordering experience. With a user-friendly interface, real-time order tracking, and a commitment to exceptional customer service, OrderUp takes the hassle out of mealtime. Just a few taps, and your next delicious adventure is on its way!
        </p>
    </div>
</section>
                      
        </div>
    </form>
</body>
</html>

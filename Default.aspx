<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="neworder.Default" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>OrderUp</title>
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

        <!-- JUST THE FULL IMAGE -->
        <img src="image/fooddelivery.jpg" class="banner-image" />

        <div class="footer">
            Order Eat Repeat!!          OrderUp!!!
        </div>

    </form>
</body>
</html>

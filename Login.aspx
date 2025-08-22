<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="neworder.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>OrderUp Login</title>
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

    .login-container {
        width: 350px;
        margin: 60px auto;
        background-color: white;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0px 0px 12px #aaa;
    }

    .login-container h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #333;
    }

    .form-group {
        margin-bottom: 20px;
    }

    label {
        display: block;
        margin-bottom: 5px;
        font-weight: bold;
    }

    input[type="text"], input[type="password"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 8px;
    }

    .btn-login {
        background-color: #00bfff;
        color: white;
        padding: 10px 15px;
        border: none;
        width: 100%;
        border-radius: 8px;
        font-weight: bold;
        cursor: pointer;
    }

    .btn-login:hover {
        background-color: #0099cc;
    }

    .register-link {
        text-align: center;
        margin-top: 20px;
    }

    .register-link a {
        color: #00bfff;
        text-decoration: none;
    }
</style>
</head>
<body style="background-image: url('images/login.jpg'); background-size: cover; background-repeat: no-repeat;">
    <form id="form1" runat="server">
        <div class="header">OrderUp</div>
        <div class="navbar">
            <a href="Default.aspx">Home</a>
            <a href="Register.aspx">Sign up</a>
            <a href="Aboutus.aspx">About Us</a>
            <a href="Contact.aspx">Contact</a>
        </div>

        <div class="login-container">
            <h2>Login</h2>
            <div class="form-group">
                <label for="txtUsername">Username</label>
                <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>
            </div>
            <div class="form-group">
                <label for="txtPassword">Password</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
            </div>
            <asp:Button ID="btnlogin" runat="server" Text="Login" CssClass="btn-login" OnClick="btnlogin_Click" />
            <asp:Label ID="lblLogin" runat="server" ForeColor="Red" Font-Bold="True"></asp:Label>
            <div class="register-link">
                Don't have an account? <a href="Register.aspx">Register here</a>
            </div>
        </div>
    </form>
</body>
</html>

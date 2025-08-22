<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="neworder.Register" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>New User - Register</title>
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


     .form-container {
         background-color: white;
         width: 500px;
         margin: 40px auto;
         padding: 30px;
         border-radius: 10px;
         box-shadow: 0px 0px 12px rgba(0,0,0,0.1);
     }

     .form-container label {
         display: block;
         margin-top: 15px;
         font-weight: bold;
         width: 492px;
     }

     .form-container input[type="text"],
     .form-container input[type="password"],
     .form-container input[type="email"] {
         width: 100%;
         padding: 10px;
         margin-top: 5px;
         border: 1px solid #ccc;
         border-radius: 5px;
     }

     .form-container .radio-group {
         margin-top: 10px;
     }

     .form-container .btn-group {
         margin-top: 25px;
     }

     .form-container input[type="submit"],
     .form-container input[type="button"] {
         padding: 10px 20px;
         background-color: #4fb0e7;
         border: none;
         color: white;
         border-radius: 5px;
         cursor: pointer;
         margin-right: 10px;
     }

     .form-container input[type="submit"]:hover,
     .form-container input[type="button"]:hover {
         background-color: #3194cb;
     }

     .message {
         margin-top: 20px;
         font-size: 16px;
         color: darkblue;
     }
     .radio-group {
         display: flex;
         gap: 20px; /* space between buttons */
         align-items: center;
         margin-top: 5px;
         margin-bottom: 10px;
     }
 </style>
</head>
<body>
    <form id="form1" runat="server">
    <div class="header">OrderUp</div>
    <div class="nav">
        <a href="Default.aspx">Home</a>
        <a href="Login.aspx">Sign in</a>
        <a href="Aboutus.aspx">About</a>
        <a href="Contact.aspx">Contact Us</a>
    </div>

    <div class="form-container">
        <label>Name</label>
        <asp:TextBox ID="txtname" runat="server" />
        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtname" ErrorMessage="Name is required" ForeColor="Red" />

        <label>House Name</label>
        <asp:TextBox ID="txthousename" runat="server" />
        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txthousename" ErrorMessage="House Name is required" ForeColor="Red" />

        <label>Place</label>
        <asp:TextBox ID="txtplace" runat="server" />
        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtplace" ErrorMessage="Place is required" ForeColor="Red" />

        <label>Email</label>
        <asp:TextBox ID="txtemail" runat="server" />
        <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="txtemail" ErrorMessage="Email is required" ForeColor="Red" />
        
        <label>Phone</label>
        <asp:TextBox ID="txtphone" runat="server" />
        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtphone" ErrorMessage="Phone is required" ForeColor="Red" />

       
        <label>Username</label>
        <asp:TextBox ID="txtuname" runat="server" />
        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtuname" ErrorMessage="Username is required" ForeColor="Red" />

        <label>Password</label>
        <asp:TextBox ID="txtpwd" runat="server" TextMode="Password" Visible="True" />
        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtpwd" ErrorMessage="Password is required" ForeColor="Red" />
        <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToValidate="txtpwd" ControlToCompare="txtconfirm" ErrorMessage="Passwords do not match" ForeColor="Red" />
        <label>Confirm Password</label>
        <asp:TextBox ID="txtconfirm" runat="server" TextMode="Password" />
        

        <div class="btn-group">
            <asp:Button ID="btnregister" runat="server" Text="Save" OnClick="btnregister_Click" />
            <asp:Button ID="btncancel" runat="server" Text="Cancel" OnClick="btncancel_Click" />
        </div>

        <asp:Label ID="Label1" runat="server" CssClass="message" />
    </div>
</form>
</body>
</html>

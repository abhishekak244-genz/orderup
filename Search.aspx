<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Search.aspx.cs" Inherits="neworder.Search" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Find Your Favourite Dish</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 20px;
            display: flex;
            flex-direction: column;
            align-items: center;
            min-height: 100vh;
        }

        .container {
            background-color: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 1000px; /* Adjusted max-width */
            margin-bottom: 20px;
        }

        .header {
            font-size: 2.5em;
            font-weight: bold;
            color: #333;
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 2px solid #e0e0e0;
        }

        /* New container for top-right controls */
        .top-right-controls {
            display: flex;
            justify-content: flex-end; /* Pushes content to the right */
            width: 100%;
            margin-bottom: 10px; /* Space between controls and header */
            gap: 10px; /* Space between buttons */
        }

        .customer-logout-button,
        .order-history-button { /* Combined styles for similar buttons */
            padding: 6px 12px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 0.8em;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .customer-logout-button {
            background-color: #f44336; /* Red */
            color: white;
        }
        .customer-logout-button:hover {
            background-color: #d32f2f;
            transform: translateY(-1px);
        }

        .order-history-button {
            background-color: #007bff; /* Blue */
            color: white;
        }
        .order-history-button:hover {
            background-color: #0056b3;
            transform: translateY(-1px);
        }

        .search-section {
            display: flex;
            justify-content: center;
            align-items: flex-end;
            gap: 20px;
            margin-bottom: 40px;
            padding: 20px;
            background-color: #f8f9fa;
            border-radius: 10px;
            box-shadow: inset 0 1px 3px rgba(0,0,0,0.05);
        }

        .search-section > div {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            gap: 8px;
        }

        .center-dropdown {
            padding: 10px 15px;
            border: 1px solid #ced4da;
            border-radius: 8px;
            font-size: 1em;
            color: #495057;
            background-color: #fff;
            transition: border-color 0.2s ease, box-shadow 0.2s ease;
        }
        .center-dropdown:focus {
            border-color: #80bdff;
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
            outline: none;
        }

        .search-button {
            padding: 10px 25px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1em;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease, box-shadow 0.2s ease;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .search-button:hover {
            background-color: #0056b3;
            transform: translateY(-1px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.15);
        }
        .search-button:active {
            transform: translateY(0);
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .result-heading {
            font-size: 1.8em;
            font-weight: bold;
            color: #555;
            margin-bottom: 20px;
            text-align: center;
        }

        .centered-grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            border-radius: 8px;
            overflow: hidden; /* Ensures rounded corners apply to content */
        }

        .centered-grid th, .centered-grid td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
            vertical-align: middle;
        }

        .centered-grid th {
            background-color: #e9ecef;
            color: #333;
            font-weight: bold;
            text-transform: uppercase;
            font-size: 0.9em;
        }

        .centered-grid tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .centered-grid tr:hover {
            background-color: #e2e6ea;
        }

        .add-to-cart-button {
            padding: 8px 15px;
            background-color: #28a745; /* Green */
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 0.9em;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .add-to-cart-button:hover {
            background-color: #218838;
            transform: translateY(-1px);
        }
        .add-to-cart-button:active {
            transform: translateY(0);
            box-shadow: 0 1px 2px rgba(0,0,0,0.1);
        }

        .message-label {
            text-align: center;
            margin-top: 20px;
            font-size: 1.1em;
            font-weight: bold;
        }

        .checkout-link {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 25px;
            background-color: #6c757d; /* Grey */
            color: white;
            text-decoration: none;
            border-radius: 10px;
            font-size: 1.1em;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease, box-shadow 0.2s ease;
            box-shadow: 0 4px 8px rgba(0,0,0,0.15);
        }
        .checkout-link:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.2);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="top-right-controls">
               <!-- <asp:HyperLink ID="hlOrderHistory" runat="server" NavigateUrl="~/CustomerOrders.aspx" Text="Order History" CssClass="order-history-button"/>--> 
                <asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click" CssClass="customer-logout-button" />
            </div>
            <div class="header">
                Find your favourite Dish
            </div>

            <div class="search-section">
                <div>
                    <div style="font-size: 18px; font-weight: bold;">Search by</div>
                    <asp:DropDownList ID="DropDownList1" runat="server" CssClass="center-dropdown" Width="225px" AutoPostBack="True" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged">
                        <asp:ListItem>--SELECT--</asp:ListItem>
                        <asp:ListItem>Hotel Name</asp:ListItem>
                        <asp:ListItem>Category</asp:ListItem>
                        <asp:ListItem>Dish Name</asp:ListItem>
                    </asp:DropDownList>
                    <asp:DropDownList ID="DropDownList2" runat="server" AutoPostBack="True" CssClass="center-dropdown" Width="225px"></asp:DropDownList>
                    <asp:Button ID="Button1" runat="server" Text="Search" Width="120px" OnClick="btnsearch_Click" CssClass="search-button" />
                </div>
            </div>

            <div style="text-align: center; margin-top: 20px;">
                <div class="result-heading">
                    <asp:Label ID="lblHeading" runat="server" />
                </div>
                <asp:GridView ID="GridView1" runat="server" Width="100%" AutoGenerateColumns="false"
                    HeaderStyle-HorizontalAlign="Center" RowStyle-HorizontalAlign="Center"
                    GridLines="None" CssClass="centered-grid" OnRowCommand="GridView1_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="DishId" HeaderText="Dish Id" />
                        <asp:BoundField DataField="DishName" HeaderText="Dish Name" />
                        <asp:BoundField DataField="DishPrice" HeaderText="Dish Price" />
                        <asp:BoundField DataField="Category" HeaderText="Category" />
                        <asp:BoundField DataField="HotelName" HeaderText="Hotel Name" />
                        <asp:BoundField DataField="Place" HeaderText="Place" />

                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:Button ID="btnAdd" runat="server" Text="Add to Cart" CommandName="AddToCart" CommandArgument='<%# Eval("DishId") %>' CssClass="add-to-cart-button" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
                <asp:Label ID="lblCartMessage" runat="server" Text="" CssClass="message-label"></asp:Label>

                <%-- HyperLink for Proceed to Checkout --%>
                <asp:HyperLink ID="hlProceedToCheckout" runat="server" NavigateUrl="~/Cart.aspx" Text="Proceed to Checkout" CssClass="checkout-link" Visible="false" />
            </div>
        </div>
    </form>
</body>
</html>
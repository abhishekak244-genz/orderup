<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="neworder.Cart" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Your Cart</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet"/>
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
            max-width: 900px;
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

        .cart-grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            border-radius: 8px;
            overflow: hidden;
        }

        .cart-grid th, .cart-grid td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
            vertical-align: middle;
        }

        .cart-grid th {
            background-color: #e9ecef;
            color: #333;
            font-weight: bold;
            text-transform: uppercase;
            font-size: 0.9em;
        }

        .cart-grid tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .cart-grid tr:hover {
            background-color: #e2e6ea;
        }

        .grid-action-button {
            padding: 6px 12px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 0.85em;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease;
            box-shadow: 0 1px 2px rgba(0,0,0,0.1);
            margin: 2px;
        }
        .grid-action-button.reduce {
            background-color: #ffc107; /* Yellow */
            color: #333;
        }
        .grid-action-button.reduce:hover {
            background-color: #e0a800;
        }
        .grid-action-button.add { /* New style for add button */
            background-color: #17a2b8; /* Info blue */
            color: white;
        }
        .grid-action-button.add:hover {
            background-color: #138496;
        }
        .grid-action-button.delete {
            background-color: #dc3545; /* Red */
            color: white;
        }
        .grid-action-button.delete:hover {
            background-color: #c82333;
        }

        .total-section {
            text-align: right;
            font-size: 1.5em;
            font-weight: bold;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid #e0e0e0;
        }

        .checkout-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
        }

        .action-button {
            padding: 12px 25px;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            font-size: 1.1em;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease, box-shadow 0.2s ease;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        .action-button.confirm {
            background-color: #28a745; /* Green */
            color: white;
        }
        .action-button.confirm:hover {
            background-color: #218838;
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.15);
        }
        .action-button.continue {
            background-color: #6c757d; /* Grey */
            color: white;
        }
        .action-button.continue:hover {
            background-color: #5a6268;
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.15);
        }

        .message-label {
            text-align: center;
            margin-top: 20px;
            font-size: 1.1em;
            font-weight: bold;
        }

        .empty-cart-message {
            text-align: center;
            font-size: 1.2em;
            color: #888;
            margin-top: 50px;
        }

        .delivery-details-section {
            margin-top: 30px;
            padding: 25px;
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            background-color: #fdfdfd;
        }

        .delivery-details-section h3 {
            font-size: 1.8em;
            color: #555;
            margin-bottom: 20px;
            text-align: center;
            border-bottom: 1px solid #eee;
            padding-bottom: 10px;
        }

        .form-group {
            margin-bottom: 15px;
            display: flex;
            flex-direction: column;
            gap: 5px;
        }

        .form-group label {
            font-weight: 600;
            color: #495057;
        }

        .form-group input[type="text"] {
            padding: 10px 12px;
            border: 1px solid #ced4da;
            border-radius: 8px;
            font-size: 1em;
            width: calc(100% - 24px); /* Account for padding */
            max-width: 400px;
        }
        .form-group input[type="text"]:focus {
            border-color: #80bdff;
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.25);
            outline: none;
        }

        .validation-error {
            color: #dc3545; /* Red for validation errors */
            font-size: 0.9em;
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                Your Shopping Cart
            </div>

            <asp:Label ID="lblEmptyCartMessage" runat="server" Text="Your cart is empty." Visible="false" CssClass="empty-cart-message"></asp:Label>

            <asp:GridView ID="gvCartItems" runat="server" AutoGenerateColumns="false" CssClass="cart-grid"
                DataKeyNames="CartItemId" OnRowCommand="gvCartItems_RowCommand">
                <Columns>
                    <asp:BoundField DataField="DishName" HeaderText="Dish Name" />
                    <asp:BoundField DataField="DishPrice" HeaderText="Price" DataFormatString="{0:C}" />
                    <asp:TemplateField HeaderText="Quantity">
                        <ItemTemplate>
                            <asp:Button ID="btnReduce" runat="server" Text="-" CommandName="ReduceQuantity" CommandArgument='<%# Eval("CartItemId") %>' CssClass="grid-action-button reduce" />
                            <asp:Label ID="lblQuantity" runat="server" Text='<%# Eval("Quantity") %>' CssClass="mx-2" />
                            <asp:Button ID="btnIncrease" runat="server" Text="+" CommandName="IncreaseQuantity" CommandArgument='<%# Eval("CartItemId") %>' CssClass="grid-action-button add" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" DataFormatString="{0:C}" />
                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="DeleteItem" CommandArgument='<%# Eval("CartItemId") %>' CssClass="grid-action-button delete" OnClientClick="return confirm('Are you sure you want to remove this item?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>

            <div class="total-section">
                Grand Total: <asp:Label ID="lblGrandTotal" runat="server" Text="0.00"></asp:Label>
            </div>

            <asp:Panel ID="pnlDeliveryDetails" runat="server" CssClass="delivery-details-section">
                <h3>Delivery Information</h3>
                <div class="form-group">
                    <label for="<%= txtCustomerName.ClientID %>">Your Name:</label>
                    <asp:TextBox ID="txtCustomerName" runat="server" placeholder="Enter your full name"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvCustomerName" runat="server" ControlToValidate="txtCustomerName"
                        ErrorMessage="Name is required." ForeColor="Red" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="<%= txtDeliveryHouseName.ClientID %>">House Name/No.:</label>
                    <asp:TextBox ID="txtDeliveryHouseName" runat="server" placeholder="Enter house name or number"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDeliveryHouseName" runat="server" ControlToValidate="txtDeliveryHouseName"
                        ErrorMessage="House name/number is required." ForeColor="Red" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="<%= txtDeliveryPlace.ClientID %>">Place:</label>
                    <asp:TextBox ID="txtDeliveryPlace" runat="server" placeholder="Enter your locality/place"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDeliveryPlace" runat="server" ControlToValidate="txtDeliveryPlace"
                        ErrorMessage="Place is required." ForeColor="Red" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label for="<%= txtDeliveryPhoneNo.ClientID %>">Phone Number:</label>
                    <asp:TextBox ID="txtDeliveryPhoneNo" runat="server" placeholder="Enter your contact number"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDeliveryPhoneNo" runat="server" ControlToValidate="txtDeliveryPhoneNo"
                        ErrorMessage="Phone number is required." ForeColor="Red" CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revDeliveryPhoneNo" runat="server" ControlToValidate="txtDeliveryPhoneNo"
                        ValidationExpression="^\d{10}$" ErrorMessage="Phone number must be 10 digits." ForeColor="Red" CssClass="validation-error" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>
            </asp:Panel>

            <div class="checkout-buttons">
                <asp:Button ID="btnConfirmOrder" runat="server" Text="Confirm Order" OnClick="btnConfirmOrder_Click" CssClass="action-button confirm" />
                <asp:Button ID="btnBackToSearch" runat="server" Text="Continue Shopping" OnClick="btnBackToSearch_Click" CssClass="action-button continue" />
            </div>

            <asp:Label ID="lblCartMessage" runat="server" Text="" CssClass="message-label"></asp:Label>
        </div>
    </form>
</body>
</html>

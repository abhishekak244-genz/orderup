<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CustomerOrders.aspx.cs" Inherits="neworder.CustomerOrders" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Your Order History</title>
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
            max-width: 1000px;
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

        .customer-grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            border-radius: 8px;
            overflow: hidden;
        }

        .customer-grid th, .customer-grid td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
            vertical-align: middle;
        }

        .customer-grid th {
            background-color: #e9ecef;
            color: #333;
            font-weight: bold;
            text-transform: uppercase;
            font-size: 0.9em;
        }

        .customer-grid tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .customer-grid tr:hover {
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
        .grid-action-button.view-details {
            background-color: #17a2b8; /* Info blue */
            color: white;
        }
        .grid-action-button.view-details:hover {
            background-color: #138496;
        }

        .message-label {
            text-align: center;
            margin-top: 20px;
            font-size: 1.1em;
            font-weight: bold;
        }

        .order-details-panel {
            margin-top: 20px;
            border-top: 1px solid #e0e0e0;
            padding-top: 20px;
        }

        .order-details-panel h4 {
            font-size: 1.5em;
            color: #666;
            margin-bottom: 15px;
            text-align: center;
        }

        .back-button {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #6c757d;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 1em;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .back-button:hover {
            background-color: #5a6268;
            transform: translateY(-1px);
        }
        /* New style for the home button */
        .home-button {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background-color: #007bff; /* Primary blue */
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-size: 1em;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            margin-left: 10px; /* Space it out from the back button if they are side-by-side */
        }
        .home-button:hover {
            background-color: #0056b3;
            transform: translateY(-1px);
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                Your Order History
                <br />
                <a href="Default.aspx" class="home-button">Back to Home</a>
            </div>

            <asp:Label ID="lblMessage" runat="server" Text="" CssClass="message-label"></asp:Label>

            <asp:Panel ID="pnlOrderList" runat="server" Visible="true">
                <asp:GridView ID="gvCustomerOrders" runat="server" AutoGenerateColumns="false" CssClass="customer-grid"
                    DataKeyNames="OrderId" OnRowCommand="gvCustomerOrders_RowCommand">
                    <Columns>
                        <asp:BoundField DataField="OrderId" HeaderText="Order ID" />
                        <asp:BoundField DataField="OrderDate" HeaderText="Order Date" DataFormatString="{0:g}" />
                        <asp:BoundField DataField="GrandTotal" HeaderText="Grand Total" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="OrderStatus" HeaderText="Status" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button ID="btnViewDetails" runat="server" Text="View Details" CommandName="ViewOrderDetails" CommandArgument='<%# Eval("OrderId") %>' CssClass="grid-action-button view-details" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </asp:Panel>

            <asp:Panel ID="pnlOrderDetails" runat="server" Visible="false" CssClass="order-details-panel">
                <h4>Details for Order ID: <asp:Label ID="lblCurrentOrderId" runat="server" /></h4>
                <asp:GridView ID="gvCustomerOrderDetails" runat="server" AutoGenerateColumns="false" CssClass="customer-grid">
                    <Columns>
                        <asp:BoundField DataField="DishName" HeaderText="Dish Name" />
                        <asp:BoundField DataField="DishPrice" HeaderText="Price" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="Quantity" HeaderText="Quantity" />
                        <asp:BoundField DataField="Subtotal" HeaderText="Subtotal" DataFormatString="{0:C}" />
                        <asp:TemplateField HeaderText="Delivery Status">
                            <ItemTemplate>
                                <asp:Label ID="lblDeliveryStatus" runat="server" Text='<%# Eval("IsOutForDelivery").ToString() == "True" ? "Out for Delivery" : "Pending Dispatch" %>'></asp:Label>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
                <asp:Button ID="btnBackToOrders" runat="server" Text="Back to Orders" OnClick="btnBackToOrders_Click" CssClass="back-button" />
                <a href="Default.aspx" class="home-button">Back to Home</a>
            </asp:Panel>
        </div>
    </form>
</body>
</html>

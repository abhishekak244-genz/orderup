<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="neworder.Admin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Panel</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link  href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet" />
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
            max-width: 1200px; /* Wider for admin content */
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
            position: relative; /* For positioning logout button */
        }

        .logout-button {
            position: absolute;
            top: 15px;
            right: 20px;
            padding: 8px 15px;
            background-color: #dc3545; /* Red */
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 0.9em;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .logout-button:hover {
            background-color: #c82333;
            transform: translateY(-1px);
        }


        .nav-buttons {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 30px;
            padding-bottom: 15px;
            border-bottom: 1px solid #e0e0e0;
        }

        .nav-button {
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1em;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .nav-button:hover {
            background-color: #0056b3;
            transform: translateY(-1px);
        }
        .nav-button.active {
            background-color: #28a745; /* Green for active tab */
            box-shadow: 0 4px 8px rgba(0,0,0,0.15);
        }

        .admin-section {
            padding: 20px;
            border: 1px solid #e0e0e0;
            border-radius: 10px;
            margin-bottom: 20px;
            background-color: #fdfdfd;
        }

        .admin-section h3 {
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

        .form-group input[type="text"],
        .form-group input[type="number"],
        .form-group select {
            padding: 10px 12px;
            border: 1px solid #ced4da;
            border-radius: 8px;
            font-size: 1em;
            width: calc(100% - 24px); /* Account for padding */
            max-width: 300px;
        }

        .form-buttons {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }

        .action-button {
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1em;
            font-weight: 600;
            transition: background-color 0.3s ease, transform 0.2s ease;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .action-button.primary {
            background-color: #007bff;
            color: white;
        }
        .action-button.primary:hover {
            background-color: #0056b3;
            transform: translateY(-1px);
        }
        .action-button.secondary {
            background-color: #6c757d;
            color: white;
        }
        .action-button.secondary:hover {
            background-color: #5a6268;
            transform: translateY(-1px);
        }
        .action-button.danger {
            background-color: #dc3545;
            color: white;
        }
        .action-button.danger:hover {
            background-color: #c82333;
            transform: translateY(-1px);
        }

        .admin-grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.05);
            border-radius: 8px;
            overflow: hidden;
        }

        .admin-grid th, .admin-grid td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
            vertical-align: middle;
        }

        .admin-grid th {
            background-color: #e9ecef;
            color: #333;
            font-weight: bold;
            text-transform: uppercase;
            font-size: 0.9em;
        }

        .admin-grid tr:nth-child(even) {
            background-color: #f8f9fa;
        }

        .admin-grid tr:hover {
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
        .grid-action-button.edit {
            background-color: #ffc107; /* Yellow */
            color: #333;
        }
        .grid-action-button.edit:hover {
            background-color: #e0a800;
        }
        .grid-action-button.delete {
            background-color: #dc3545; /* Red */
            color: white;
        }
        .grid-action-button.delete:hover {
            background-color: #c82333;
        }
        .grid-action-button.select {
            background-color: #17a2b8; /* Info blue */
            color: white;
        }
        .grid-action-button.select:hover {
            background-color: #138496;
        }
        .grid-action-button.update-status { /* New style for update status button */
            background-color: #007bff;
            color: white;
        }
        .grid-action-button.update-status:hover {
            background-color: #0056b3;
        }


        .message-label {
            text-align: center;
            margin-top: 20px;
            font-size: 1.1em;
            font-weight: bold;
        }

        /* Styles for Order Details nested grid */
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

        .out-for-delivery-checkbox {
            transform: scale(1.2); /* Make checkbox slightly larger */
            margin-right: 5px;
        }

        .status-dropdown { /* Style for the new status dropdown */
            padding: 8px 10px;
            border: 1px solid #ced4da;
            border-radius: 6px;
            font-size: 0.9em;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="header">
                Admin Panel
                <asp:Button ID="btnLogout" runat="server" Text="Logout" OnClick="btnLogout_Click" CssClass="logout-button" />
            </div>

            <div class="nav-buttons">
                <asp:Button ID="btnShowDishes" runat="server" Text="Manage Dishes" OnClick="btnShowSection_Click" CommandArgument="Dishes" CssClass="nav-button" />
                <asp:Button ID="btnShowHotels" runat="server" Text="Manage Hotels" OnClick="btnShowSection_Click" CommandArgument="Hotels" CssClass="nav-button" />
                <asp:Button ID="btnShowCategories" runat="server" Text="Manage Categories" OnClick="btnShowSection_Click" CommandArgument="Categories" CssClass="nav-button" />
                <%-- <asp:Button ID="btnShowOrders" runat="server" Text="Manage Orders" OnClick="btnShowSection_Click" CommandArgument="Orders" CssClass="nav-button" /> --%>
                 <asp:HyperLink ID="hlOrderHistory" runat="server" NavigateUrl="~/CustomerOrders.aspx" Text="Order History" CssClass="nav-button"/>
            </div>

            <asp:Panel ID="pnlDishes" runat="server" Visible="true" CssClass="admin-section">
                <h3>Dish Management</h3>
                <div class="form-group">
                    <label for="<%= txtDishId.ClientID %>">Dish ID (for edit/delete):</label>
                    <asp:TextBox ID="txtDishId" runat="server" placeholder="Auto-generated for new, enter for edit/delete"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="<%= txtDishName.ClientID %>">Dish Name:</label>
                    <asp:TextBox ID="txtDishName" runat="server"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="<%= txtDishPrice.ClientID %>">Price:</label>
                    <asp:TextBox ID="txtDishPrice" runat="server" TextMode="Number"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="<%= ddlDishCategory.ClientID %>">Category:</label>
                    <asp:DropDownList ID="ddlDishCategory" runat="server" CssClass="center-dropdown"></asp:DropDownList>
                </div>
                <div class="form-group">
                    <label for="<%= ddlDishHotel.ClientID %>">Hotel:</label>
                    <asp:DropDownList ID="ddlDishHotel" runat="server" CssClass="center-dropdown"></asp:DropDownList>
                </div>
                <div class="form-buttons">
                    <asp:Button ID="btnAddDish" runat="server" Text="Add Dish" OnClick="btnAddDish_Click" CssClass="action-button primary" />
                    <asp:Button ID="btnUpdateDish" runat="server" Text="Update Dish" OnClick="btnUpdateDish_Click" CssClass="action-button secondary" />
                    <asp:Button ID="btnDeleteDish" runat="server" Text="Delete Dish" OnClick="btnDeleteDish_Click" CssClass="action-button danger" OnClientClick="return confirm('Are you sure you want to delete this dish?');" />
                    <asp:Button ID="btnClearDishForm" runat="server" Text="Clear Form" OnClick="btnClearDishForm_Click" CssClass="action-button secondary" />
                </div>
                <asp:Label ID="lblDishMessage" runat="server" Text="" CssClass="message-label"></asp:Label>
                <asp:GridView ID="gvDishes" runat="server" AutoGenerateColumns="false" CssClass="admin-grid"
                    DataKeyNames="DishId" OnRowEditing="gvDishes_RowEditing" OnRowDeleting="gvDishes_RowDeleting">
                    <Columns>
                        <asp:BoundField DataField="DishId" HeaderText="ID" />
                        <asp:BoundField DataField="DishName" HeaderText="Name" />
                        <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="{0:C}" />
                        <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                        <asp:BoundField DataField="HotelName" HeaderText="Hotel" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="Edit" CssClass="grid-action-button edit" />
                                <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="Delete" CssClass="grid-action-button delete" OnClientClick="return confirm('Are you sure you want to delete this dish?');" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </asp:Panel>

            <asp:Panel ID="pnlHotels" runat="server" Visible="false" CssClass="admin-section">
                <h3>Hotel Management</h3>
                <div class="form-group">
                    <label for="<%= txtHotelId.ClientID %>">Hotel ID (for edit/delete):</label>
                    <asp:TextBox ID="txtHotelId" runat="server" placeholder="Auto-generated for new, enter for edit/delete"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="<%= txtHotelName.ClientID %>">Hotel Name:</label>
                    <asp:TextBox ID="txtHotelName" runat="server"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="<%= txtHotelPlace.ClientID %>">Place:</label>
                    <asp:TextBox ID="txtHotelPlace" runat="server"></asp:TextBox>
                </div>
                <div class="form-buttons">
                    <asp:Button ID="btnAddHotel" runat="server" Text="Add Hotel" OnClick="btnAddHotel_Click" CssClass="action-button primary" />
                    <asp:Button ID="btnUpdateHotel" runat="server" Text="Update Hotel" OnClick="btnUpdateHotel_Click" CssClass="action-button secondary" />
                    <asp:Button ID="btnDeleteHotel" runat="server" Text="Delete Hotel" OnClick="btnDeleteHotel_Click" CssClass="action-button danger" OnClientClick="return confirm('Are you sure you want to delete this hotel?');" />
                    <asp:Button ID="btnClearHotelForm" runat="server" Text="Clear Form" OnClick="btnClearHotelForm_Click" CssClass="action-button secondary" />
                </div>
                <asp:Label ID="lblHotelMessage" runat="server" Text="" CssClass="message-label"></asp:Label>
                <asp:GridView ID="gvHotels" runat="server" AutoGenerateColumns="false" CssClass="admin-grid"
                    DataKeyNames="HotelId" OnRowEditing="gvHotels_RowEditing" OnRowDeleting="gvHotels_RowDeleting">
                    <Columns>
                        <asp:BoundField DataField="HotelId" HeaderText="ID" />
                        <asp:BoundField DataField="HotelName" HeaderText="Name" />
                        <asp:BoundField DataField="HotelPlace" HeaderText="Place" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="Edit" CssClass="grid-action-button edit" />
                                <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="Delete" CssClass="grid-action-button delete" OnClientClick="return confirm('Are you sure you want to delete this hotel?');" />
                            </ItemTemplate>
                             </asp:TemplateField>
                        </Columns>
                </asp:GridView>
            </asp:Panel>

            <asp:Panel ID="pnlCategories" runat="server" Visible="false" CssClass="admin-section">
                <h3>Category Management</h3>
                <div class="form-group">
                    <label for="<%= txtCategoryId.ClientID %>">Category ID (for edit/delete):</label>
                    <asp:TextBox ID="txtCategoryId" runat="server" placeholder="Auto-generated for new, enter for edit/delete"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label for="<%= txtCategoryName.ClientID %>">Category Name:</label>
                    <asp:TextBox ID="txtCategoryName" runat="server"></asp:TextBox>
                </div>
                <div class="form-buttons">
                    <asp:Button ID="btnAddCategory" runat="server" Text="Add Category" OnClick="btnAddCategory_Click" CssClass="action-button primary" />
                    <asp:Button ID="btnUpdateCategory" runat="server" Text="Update Category" OnClick="btnUpdateCategory_Click" CssClass="action-button secondary" />
                    <asp:Button ID="btnDeleteCategory" runat="server" Text="Delete Category" OnClick="btnDeleteCategory_Click" CssClass="action-button danger" OnClientClick="return confirm('Are you sure you want to delete this category?');" />
                    <asp:Button ID="btnClearCategoryForm" runat="server" Text="Clear Form" OnClick="btnClearCategoryForm_Click" CssClass="action-button secondary" />
                </div>
                <asp:Label ID="lblCategoryMessage" runat="server" Text="" CssClass="message-label"></asp:Label>
                <asp:GridView ID="gvCategories" runat="server" AutoGenerateColumns="false" CssClass="admin-grid"
                    DataKeyNames="CategoryId" OnRowEditing="gvCategories_RowEditing" OnRowDeleting="gvCategories_RowDeleting">
                    <Columns>
                        <asp:BoundField DataField="CategoryId" HeaderText="ID" />
                        <asp:BoundField DataField="CategoryName" HeaderText="Name" />
                        <asp:TemplateField HeaderText="Actions">
                            <ItemTemplate>
                                <asp:Button ID="btnEdit" runat="server" Text="Edit" CommandName="Edit" CssClass="grid-action-button edit" />
                                <asp:Button ID="btnDelete" runat="server" Text="Delete" CommandName="Delete" CssClass="grid-action-button delete" OnClientClick="return confirm('Are you sure you want to delete this category?');" />
                            </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                </asp:GridView>
            </asp:Panel>
        </div>
    </form>
</body>
</html>

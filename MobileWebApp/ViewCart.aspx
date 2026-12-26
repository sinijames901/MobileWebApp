<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master"
    AutoEventWireup="true" CodeBehind="ViewCart.aspx.cs"
    Inherits="MobileWebApp.AddToCart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <style>
        .cart-container {
            width: 90%;
            margin: 40px auto;
            background-color: #ffffff;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0px 4px 15px rgba(0,0,0,0.15);
        }

        .cart-title {
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 25px;
            color: #333333;
        }

        .cart-grid {
            width: 100%;
            border-collapse: collapse;
            font-family: Arial, sans-serif;
        }

        .cart-grid th {
            background-color: #222222;
            color: white;
            padding: 15px;
            text-align: center;
            font-size: 16px;
        }

        .cart-grid td {
            padding: 15px;
            text-align: center;
            border-bottom: 1px solid #dddddd;
            vertical-align: middle;
        }

        .cart-grid tr:hover {
            background-color: #f5f5f5;
        }

        .cart-grid img {
            width: 90px;
            height: 90px;
            object-fit: contain;
            border-radius: 8px;
        }

        .cart-grid td:nth-child(4) {
            font-weight: bold;
            color: #198754;
        }

        /* Edit Button */
        .edit-btn {
            background-color: #0d6efd;
            color: white;
            border: none;
            padding: 8px 18px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            margin-right: 5px;
        }

        .edit-btn:hover {
            background-color: #0b5ed7;
        }

        /* Update Button */
        .update-btn {
            background-color: #198754;
            color: white;
            border: none;
            padding: 8px 18px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
            margin-right: 5px;
        }

        .update-btn:hover {
            background-color: #157347;
        }

        /* Cancel Button */
        .cancel-btn {
            background-color: #6c757d;
            color: white;
            border: none;
            padding: 8px 18px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
        }

        .cancel-btn:hover {
            background-color: #5c636a;
        }

        /* Delete Button */
        .delete-btn {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 8px 18px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 14px;
        }

        .delete-btn:hover {
            background-color: #bb2d3b;
        }

        /* Quantity TextBox */
        .quantity-box {
            width: 60px;
            padding: 6px;
            text-align: center;
        }

       
.confirm-section {
    margin-top: 30px;
    padding: 20px;
    text-align: right;
    background-color: #f8f9fa;
    border-top: 2px solid #f0f0f0;
    border-radius: 8px;
}

.confirm-btn {
    background-color: #198754;
    color: white;
    border: none;
    padding: 12px 30px;
    border-radius: 6px;
    cursor: pointer;
    font-size: 16px;
    font-weight: bold;
    transition: 0.3s;
}

.confirm-btn:hover {
    background-color: #146c43;
}



        @media screen and (max-width: 600px) {

            .cart-container {
                width: 95%;
                padding: 10px;
            }

            .cart-title {
                font-size: 22px;
            }

            .cart-grid th,
            .cart-grid td {
                padding: 8px;
                font-size: 13px;
            }

            .cart-grid img {
                width: 60px;
                height: 60px;
            }
        }
    </style>

    <div class="cart-container">

        <div class="cart-title">
            🛒 My Shopping Cart
        </div>

        <asp:GridView ID="GridView1"
            runat="server"
            AutoGenerateColumns="False"
            EmptyDataText="Cart is Empty"
            CssClass="cart-grid"
            DataKeyNames="Cart_Id"
            OnRowEditing="GridView1_RowEditing"
            OnRowUpdating="GridView1_RowUpdating"
            OnRowCancelingEdit="GridView1_RowCancelingEdit"
            OnRowDeleting="GridView1_RowDeleting">

            <Columns>

                <asp:BoundField
                    DataField="Prod_Name"
                    HeaderText="Product Name"
                    ReadOnly="True" />

                <asp:TemplateField HeaderText="Product Image">
        <ItemTemplate>
            <asp:Image ID="imgProduct"
                runat="server"
                ImageUrl='<%# Eval("Prod_Img") %>'
                Width="100px"
                Height="100px" />
        </ItemTemplate>

        <EditItemTemplate>
            <asp:Image ID="imgProductEdit"
                runat="server"
                ImageUrl='<%# Eval("Prod_Img") %>'
                Width="100px"
                Height="100px" />
        </EditItemTemplate>
    </asp:TemplateField>

               <asp:BoundField
        DataField="Quantity"
        HeaderText="Quantity" />

                <asp:BoundField
                    DataField="Subtotal"
                    HeaderText="Subtotal"/>

                <asp:TemplateField HeaderText="Action">

                    <ItemTemplate>

                        <asp:Button
                            ID="btnEdit"
                            runat="server"
                            Text="Edit"
                            CommandName="Edit"
                            CssClass="edit-btn" />

                        <asp:Button
                            ID="btnDelete"
                            runat="server"
                            Text="Delete"
                            CommandName="Delete"
                            CssClass="delete-btn" />

                    </ItemTemplate>

                    <EditItemTemplate>

                        <asp:Button
                            ID="btnUpdate"
                            runat="server"
                            Text="Update"
                            CommandName="Update"
                            CssClass="update-btn" />

                        <asp:Button
                            ID="btnCancel"
                            runat="server"
                            Text="Cancel"
                            CommandName="Cancel"
                            CssClass="cancel-btn" />

                    </EditItemTemplate>

                </asp:TemplateField>

            </Columns>

        </asp:GridView>


        <div class="confirm-section"> 
  <asp:Button 
    ID="btnConfirm" 
    runat="server" 
    Text="✓ Confirm Order"
    CssClass="confirm-btn" 
    OnClick="btnConfirm_Click" 
    OnClientClick="return confirm('Are you sure you want to confirm this order?');" /> 
</div>

    </div>

</asp:Content>

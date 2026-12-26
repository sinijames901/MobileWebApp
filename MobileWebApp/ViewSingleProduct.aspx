<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="ViewSingleProduct.aspx.cs"
    Inherits="MobileWebApp.ViewSingleProduct" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .product-container {
            display: flex;
            width: 900px;
            min-height: 480px;
            margin: 50px auto;
            padding: 30px;
            border: 1px solid #eeeeee;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.10);
            background-color: white;
            gap: 35px;
        }

        .product-image-section {
            width: 400px;
            display: flex;
            align-items: center;
            justify-content: center;
            background-color: #f8f9fa;
            border-radius: 12px;
            padding: 20px;
        }

        .product-image {
            width: 350px;
            height: 350px;
            object-fit: contain;
        }

        .product-details {
            width: 500px;
            padding: 20px 10px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .product-name {
            font-size: 32px;
            font-weight: bold;
            color: #222222;
            margin-bottom: 15px;
        }

        .product-description {
            font-size: 17px;
            line-height: 1.6;
            color: #666666;
            margin-bottom: 20px;
        }

        .product-price {
            font-size: 28px;
            font-weight: bold;
            color: #e67e00;
            margin-bottom: 25px;
        }

        .quantity-label {
            font-size: 16px;
            font-weight: bold;
            color: #333333;
            margin-right: 10px;
        }

        .quantity-dropdown {
            padding: 8px 12px;
            border: 1px solid #cccccc;
            border-radius: 6px;
            font-size: 15px;
            outline: none;
        }

        .quantity-section {
            margin-bottom: 25px;
        }

        .button-section {
            display: flex;
            gap: 12px;
            align-items: center;
            flex-wrap: wrap;
        }

        .add-cart-button {
            padding: 13px 25px;
            background: linear-gradient(135deg, #ff9f1c, #ff6b00);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 0 4px 10px rgba(255,107,0,0.25);
            transition: 0.3s;
        }

        .add-cart-button:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 14px rgba(255,107,0,0.35);
        }

        .continue-button {
            padding: 13px 20px;
            background-color: white;
            color: #007bff;
            border: 2px solid #007bff;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .continue-button:hover {
            background-color: #007bff;
            color: white;
        }

        .view-cart-button {
            padding: 13px 22px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            box-shadow: 0 4px 8px rgba(40,167,69,0.20);
            transition: 0.3s;
        }

        .view-cart-button:hover {
            background-color: #218838;
            transform: translateY(-2px);
        }

        @media screen and (max-width: 950px) {
            .product-container {
                width: 90%;
                flex-direction: column;
                align-items: center;
            }

            .product-image-section,
            .product-details {
                width: 90%;
            }
        }
    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="product-container">

        <!-- Product Image -->
        <div class="product-image-section">

            <asp:Image ID="ProductImage"
                runat="server"
                CssClass="product-image" />

        </div>


        <!-- Product Details -->
        <div class="product-details">

            <!-- Product Name -->
            <asp:Label ID="ProductName"
                runat="server"
                CssClass="product-name">
            </asp:Label>


            <!-- Product Description -->
            <asp:Label ID="ProductDescription"
                runat="server"
                CssClass="product-description">
            </asp:Label>


            <!-- Product Price -->
            <asp:Label ID="ProductPrice"
                runat="server"
                CssClass="product-price">
            </asp:Label>


            <!-- Quantity -->
            <div class="quantity-section">

                <span class="quantity-label">
                    Quantity:
                </span>

                <asp:DropDownList ID="ddlQuantity"
                    runat="server"
                    CssClass="quantity-dropdown">
                </asp:DropDownList>

            </div>


            <!-- Buttons -->
            <div class="button-section">

                <!-- Add To Cart -->
                <asp:Button ID="btnAddToCart"
                    runat="server"
                    Text="🛒 Add to Cart"
                    CssClass="add-cart-button"
                    OnClick="btnAddToCart_Click" />


                <!-- Continue Shopping -->
                <asp:Button ID="btnContinue"
                    runat="server"
                    Text="← Continue Shopping"
                    CssClass="continue-button"
                    OnClick="btnContinue_Click" />


                <!-- View Cart -->
                <asp:Button ID="btnViewCart"
                    runat="server"
                    Text="View Cart 🛒"
                    CssClass="view-cart-button"
                    OnClick="btnViewCart_Click" />

            </div>

        </div>

    </div>

</asp:Content>

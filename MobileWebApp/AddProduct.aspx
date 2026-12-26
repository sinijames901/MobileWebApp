<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="MobileWebApp.AddProduct" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <title>Add Product</title>

    <meta name="viewport"
        content="width=device-width, initial-scale=1.0" />

    <link href="css/bootstrap.min.css"
        rel="stylesheet" />

    <style>

        body {
            background-color: #f5f6fa;
            font-family: Arial, sans-serif;
        }

        .product-container {
            max-width: 700px;
            margin: 50px auto;
        }

        .product-card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.10);
        }

        .product-title {
            text-align: center;
            margin-bottom: 30px;
        }

        .product-title h2 {
            font-weight: 600;
        }

        .form-control,
        .form-select {
            border-radius: 8px;
        }

        .save-btn {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            font-weight: bold;
        }

        .back-btn {
            display: block;
            text-align: center;
            margin-top: 20px;
            text-decoration: none;
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="container">

        <div class="product-container">

            <div class="product-card">

                &nbsp;<!-- Heading --><div class="product-title">

                    <h2>Add Product</h2>

                    <p class="text-muted">
                        Add a new product to your store
                    </p>

                </div>


                <!-- Category -->

                <div class="mb-4">

                    <asp:Label ID="Label1"
                        runat="server"
                        Text="Category"
                        CssClass="form-label fw-bold">
                    </asp:Label>

                    <asp:DropDownList ID="ddlCategory"
                        runat="server"
                        CssClass="form-select py-2">

                        <asp:ListItem Text="-- Select Category --"
                            Value="0">
                        </asp:ListItem>

                    </asp:DropDownList>

                </div>


                <!-- Product Name -->

                <div class="mb-4">

                    <asp:Label ID="Label2"
                        runat="server"
                        Text="Product Name"
                        CssClass="form-label fw-bold">
                    </asp:Label>

                    <asp:TextBox ID="txtProdName"
                        runat="server"
                        CssClass="form-control py-2"
                        placeholder="Enter product name">
                    </asp:TextBox>

                </div>


                <!-- Product Price -->

                <div class="mb-4">

                    <asp:Label ID="Label3"
                        runat="server"
                        Text="Product Price"
                        CssClass="form-label fw-bold">
                    </asp:Label>

                    <asp:TextBox ID="txtProdPrice"
                        runat="server"
                        CssClass="form-control py-2"
                        TextMode="Number"
                        placeholder="Enter product price">
                    </asp:TextBox>

                </div>


                <!-- Product Image -->

                <div class="mb-4">

                    <asp:Label ID="Label4"
                        runat="server"
                        Text="Product Image"
                        CssClass="form-label fw-bold">
                    </asp:Label>

                    <asp:FileUpload ID="fuProdImage"
                        runat="server"
                        CssClass="form-control" />

                </div>


                <!-- Product Description -->

                <div class="mb-4">

                    <asp:Label ID="Label5"
                        runat="server"
                        Text="Product Description"
                        CssClass="form-label fw-bold">
                    </asp:Label>

                    <asp:TextBox ID="txtProdDes"
                        runat="server"
                        TextMode="MultiLine"
                        Rows="5"
                        CssClass="form-control"
                        placeholder="Enter product description">
                    </asp:TextBox>

                </div>


                <!-- Product Stock -->

                <div class="mb-4">

                    <asp:Label ID="Label6"
                        runat="server"
                        Text="Product Stock"
                        CssClass="form-label fw-bold">
                    </asp:Label>

                    <asp:TextBox ID="txtProdStock"
                        runat="server"
                        CssClass="form-control py-2"
                        TextMode="Number"
                        placeholder="Enter available stock">
                    </asp:TextBox>

                </div>


                <!-- Add Product -->

                <div class="mt-4">

                    <asp:Button ID="btnAddProduct"
                        runat="server"
                        Text="ADD PRODUCT"
                        CssClass="btn btn-primary save-btn" OnClick="btnAddProduct_Click">
                    </asp:Button>

                </div>


                <!-- Back -->

                <a href="AdminHome.aspx"
                    class="back-btn text-primary">

                    ← Back to Admin Home

                </a>

            </div>

        </div>

    </div>

</form>
</body>
</html>

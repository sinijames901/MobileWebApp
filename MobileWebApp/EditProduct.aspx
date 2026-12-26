<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="EditProduct.aspx.cs"
    Inherits="MobileWebApp.EditProduct" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">

    <title>Edit Product</title>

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
            margin: 50px auto;
            width: 95%;
        }

        .product-card {
            background: white;
            padding: 30px;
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

        .product-grid {
            width: 100%;
            border-collapse: collapse;
        }

        .product-grid th {
            background-color: #0d6efd;
            color: white;
            padding: 12px;
            text-align: center;
        }

        .product-grid td {
            padding: 10px;
            vertical-align: middle;
        }

        .product-grid img {
            width: 70px;
            height: 70px;
            object-fit: cover;
            border-radius: 8px;
        }

        .product-grid input[type="text"] {
            width: 100%;
            padding: 6px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .product-grid input[type="file"] {
            width: 150px;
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

    <div class="container-fluid">

        <div class="product-container">

            <div class="product-card">

                <div class="product-title">

                    <h2>Edit Product</h2>

                    <p class="text-muted">
                        Update product details
                    </p>

                </div>


                <asp:GridView ID="gvProduct"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-bordered table-hover product-grid"
                    DataKeyNames="Prod_Id"
                    OnRowEditing="gvProduct_RowEditing"
                    OnRowUpdating="gvProduct_RowUpdating"
                    OnRowCancelingEdit="gvProduct_RowCancelingEdit">

                    <Columns>

                        <asp:BoundField
                            DataField="Prod_Id"
                            HeaderText="Product ID"
                            ReadOnly="True" />


                       <%-- <asp:BoundField
                            DataField="Cat_Name"
                            HeaderText="Category" />--%>


                        <asp:BoundField
                            DataField="Prod_Name"
                            HeaderText="Product Name" />


                        <asp:BoundField
                            DataField="Prod_Price"
                            HeaderText="Price" />


                        <asp:TemplateField HeaderText="Image">

                            <ItemTemplate>

                                <asp:Image
                                    ID="imgProduct"
                                    runat="server"
                                    ImageUrl='<%# Eval("Prod_Img") %>'
                                    Width="70px"
                                    Height="70px" />

                            </ItemTemplate>

                            <EditItemTemplate>

                                <asp:Image
                                    ID="imgProductEdit"
                                    runat="server"
                                    ImageUrl='<%# Eval("Prod_Img") %>'
                                    Width="70px"
                                    Height="70px" />

                                <br />

                                <asp:FileUpload
                                    ID="fuProductImage"
                                    runat="server" />

                            </EditItemTemplate>

                        </asp:TemplateField>


                        <asp:BoundField
                            DataField="Prod_Desc"
                            HeaderText="Description" />


                        <asp:BoundField
                            DataField="Prod_Stock"
                            HeaderText="Stock" />


                        <asp:BoundField
                            DataField="Prod_Status"
                            HeaderText="Status" />


                        <asp:CommandField
                            ShowEditButton="True"
                            HeaderText="Action" />

                    </Columns>

                </asp:GridView>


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
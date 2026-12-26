<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddCategory.aspx.cs" Inherits="MobileWebApp.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<%--<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
    </form>--%>

<head runat="server">

    <title>Add Category</title>

    <meta name="viewport"
        content="width=device-width, initial-scale=1.0" />

    <link href="css/bootstrap.min.css"
        rel="stylesheet" />

    <style>

        body {
            background-color: #f5f6fa;
            font-family: Arial, sans-serif;
        }

        .category-container {
            max-width: 650px;
            margin: 60px auto;
        }

        .category-card {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.10);
        }

        .category-title {
            text-align: center;
            margin-bottom: 30px;
        }

        .category-title h2 {
            font-weight: 600;
        }

        .form-control {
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

        <div class="category-container">

            <div class="category-card">

                <!-- Heading -->

                <div class="category-title">

                    <h2>Add Category</h2>

                    <p class="text-muted">
                        Create a new product category
                    </p>

                </div>


                <!-- Category Name -->

                <div class="mb-4">

                    <asp:Label ID="Label1"
                        runat="server"
                        Text="Category Name"
                        CssClass="form-label fw-bold">
                    </asp:Label>

                    <asp:TextBox ID="txtCatName"
                        runat="server"
                        CssClass="form-control py-2"
                        placeholder="Enter category name">
                    </asp:TextBox>

                </div>


                <!-- Category Description -->

                <div class="mb-4">

                    <asp:Label ID="Label2"
                        runat="server"
                        Text="Category Description"
                        CssClass="form-label fw-bold">
                    </asp:Label>

                    <asp:TextBox ID="txtCatDes"
                        runat="server"
                        TextMode="MultiLine"
                        Rows="5"
                        CssClass="form-control"
                        placeholder="Enter category description">
                    </asp:TextBox>

                </div>


                <!-- Category Image -->

                <div class="mb-4">

                    <asp:Label ID="Label3"
                        runat="server"
                        Text="Category Image"
                        CssClass="form-label fw-bold">
                    </asp:Label>

                    <asp:FileUpload ID="fuCatImage"
                        runat="server"
                        CssClass="form-control" />

                </div>


                <!-- Save Button -->

                <div class="mt-4">

                    <asp:Button ID="btnSave"
                        runat="server"
                        Text="ADD CATEGORY"
                        CssClass="btn btn-primary save-btn" OnClick="btnSave_Click">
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

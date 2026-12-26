

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminHome.aspx.cs" Inherits="MobileWebApp.AdminHome" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>Admin Dashboard</title>

    <meta name="viewport"
        content="width=device-width, initial-scale=1.0" />

    <link href="css/bootstrap.min.css"
        rel="stylesheet" />

    <style>

        body {
            background-color: #f5f6fa;
            font-family: Arial, sans-serif;
        }

        .admin-header {
            background-color: #1f2937;
            color: white;
            padding: 25px;
            text-align: center;
        }

        .admin-header h1 {
            margin: 0;
            font-weight: 600;
        }

        .admin-header p {
            margin-top: 8px;
            color: #d1d5db;
        }

        .dashboard {
            padding: 50px 20px;
        }

        .admin-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            text-align: center;
            height: 100%;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            transition: 0.3s;
        }

        .admin-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }

        .admin-image {
            width: 130px;
            height: 130px;
            object-fit: cover;
            border-radius: 10px;
            margin-bottom: 20px;
        }

        .admin-card h4 {
            font-weight: 600;
            margin-bottom: 10px;
        }

        .admin-card p {
            color: #777;
            margin-bottom: 20px;
        }

        .admin-btn {
            padding: 10px 25px;
            border-radius: 6px;
            text-decoration: none;
            color: white;
            display: inline-block;
        }

        /* Feedback Card */
.feedback-card {
    border-top: none;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
}

/* Feedback Icon */
.feedback-icon {
    width: 80px;
    height: 80px;
    background-color: #17a2b8;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 38px;
    font-weight: bold;
    margin-bottom: 20px;
}

/* Feedback Heading */
.feedback-card h4 {
    color: #444;
    font-weight: 600;
    margin-bottom: 10px;
}

/* Feedback Button */
.feedback-btn {
    padding: 10px 25px;
    border-radius: 6px;
    text-decoration: none;
    color: white;
    display: inline-block;
    background-color: #17a2b8;
    transition: 0.3s;
}

.feedback-btn:hover {
    background-color: #138496;
    color: white;
    text-decoration: none;
}


        .footer {
            text-align: center;
            padding: 20px;
            color: #777;
        }

    </style>

</head>

<body>

<form id="form1" runat="server">

    <!-- Header -->

    <div class="admin-header">

        <h1>Admin Dashboard</h1>

        <p>
            Manage your products and categories
        </p>

    </div>


    <!-- Dashboard -->

    <div class="container dashboard">

        <div class="row g-4">


            <!-- Add Category -->

            <div class="col-lg-6 col-md-6">

                <div class="admin-card">

                    <asp:Image ID="imgAddCategory"
                        runat="server"
                        ImageUrl="~/images/category.jpg"
                        CssClass="admin-image"
                        AlternateText="Add Category" />

                    <h4>Add Category</h4>

                    <p>
                        Create a new product category
                    </p>

                    <asp:HyperLink ID="lnkAddCategory"
                        runat="server"
                        NavigateUrl="~/AddCategory.aspx"
                        CssClass="admin-btn btn-primary">

                        Add Category

                    </asp:HyperLink>

                </div>

            </div>


            <!-- Add Product -->

            <div class="col-lg-6 col-md-6">

                <div class="admin-card">

                    <asp:Image ID="imgAddProduct"
                        runat="server"
                        ImageUrl="~/images/product.jpg"
                        CssClass="admin-image"
                        AlternateText="Add Product" />

                    <h4>Add Product</h4>

                    <p>
                        Add a new product to your store
                    </p>

                    <asp:HyperLink ID="lnkAddProduct"
                        runat="server"
                        NavigateUrl="~/AddProduct.aspx"
                        CssClass="admin-btn btn-success">

                        Add Product

                    </asp:HyperLink>

                </div>

            </div>


            <!-- Edit Category -->

            <div class="col-lg-6 col-md-6">

                <div class="admin-card">

                    <asp:Image ID="imgEditCategory"
                        runat="server"
                        ImageUrl="~/images/edit-category.jpg"
                        CssClass="admin-image"
                        AlternateText="Edit Category" />

                    <h4>Edit Category</h4>

                    <p>
                        Update or modify existing categories
                    </p>

                    <asp:HyperLink ID="lnkEditCategory"
                        runat="server"
                        NavigateUrl="~/EditCategory.aspx"
                        CssClass="admin-btn btn-warning">

                        Edit Category

                    </asp:HyperLink>

                </div>

            </div>


            <!-- Edit Product -->

            <div class="col-lg-6 col-md-6">

                <div class="admin-card">

                    <asp:Image ID="imgEditProduct"
                        runat="server"
                        ImageUrl="~/images/edit-product.jpg"
                        CssClass="admin-image"
                        AlternateText="Edit Product" />

                    <h4>Edit Product</h4>

                    <p>
                        Update or modify existing products
                    </p>

                    <asp:HyperLink ID="lnkEditProduct"
                        runat="server"
                        NavigateUrl="~/EditProduct.aspx"
                        CssClass="admin-btn btn-danger">

                        Edit Product

                    </asp:HyperLink>

                </div>

            </div>

              <!-- View Feedback -->

<div class="col-lg-6 col-md-6">

    <div class="admin-card feedback-card">

        <div class="feedback-icon">
            &#128172;
        </div>

        <h4>View Feedback</h4>

        <p>
            View customer feedback and reply to users
        </p>

        <asp:HyperLink ID="lnkViewFeedback"
            runat="server"
            NavigateUrl="~/ViewFeedback.aspx"
            CssClass="feedback-btn">

            View Feedback

        </asp:HyperLink>

    </div>

</div>

        </div>

    </div>


    <!-- Footer -->

    <div class="footer">

        <p>
            © 2026 Admin Panel
        </p>

    </div>

</form>

</body>

</html>
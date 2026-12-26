
<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="EditCategory.aspx.cs"
    Inherits="MobileWebApp.EditCategory" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Edit Category</title>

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
            margin: 50px auto;
            width: 95%;
        }

        .category-card {
            background: white;
            padding: 30px;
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

        .category-grid {
            width: 100%;
            border-collapse: collapse;
        }

        .category-grid th {
            background-color: #0d6efd;
            color: white;
            padding: 12px;
            text-align: center;
        }

        .category-grid td {
            padding: 10px;
            vertical-align: middle;
        }

        .category-grid img {
            width: 70px;
            height: 70px;
            object-fit: cover;
            border-radius: 8px;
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

<form id="form2" runat="server">

    <div class="container-fluid">

        <div class="category-container">

            <div class="category-card">


                <div class="category-title">

                    <h2>Edit Category</h2>

                    <p class="text-muted">
                        Update category details
                    </p>

                </div>



                <asp:GridView ID="gvCategory"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-bordered table-hover category-grid"
                    DataKeyNames="Cat_Id"
                    OnRowEditing="gvCategory_RowEditing"
                    OnRowUpdating="gvCategory_RowUpdating"
                    OnRowCancelingEdit="gvCategory_RowCancelingEdit">

                    <Columns>


                        <asp:BoundField
                            DataField="Cat_Id"
                            HeaderText="Category ID"
                            ReadOnly="True" />



                        <asp:BoundField
                            DataField="Cat_Name"
                            HeaderText="Category Name" />



                        <asp:BoundField
                            DataField="Cat_Desc"
                            HeaderText="Description" />



<%--                        <asp:ImageField
                            DataImageUrlField="Cat_Img"
                            HeaderText="Image"
                            ControlStyle-Width="70px"
                            ControlStyle-Height="70px" />--%>

                            <asp:TemplateField HeaderText="Image">
    <ItemTemplate>
        <asp:Image ID="imgCategory"
            runat="server"
            ImageUrl='<%# Eval("Cat_Img") %>'
            Width="70px"
            Height="70px" />
    </ItemTemplate>

    <EditItemTemplate>
        <asp:Image ID="imgCategoryEdit"
            runat="server"
            ImageUrl='<%# Eval("Cat_Img") %>'
            Width="70px"
            Height="70px" />

        <br />

        <asp:FileUpload ID="fuCategoryImage"
            runat="server" />
    </EditItemTemplate>
</asp:TemplateField>



                        <asp:BoundField
                            DataField="Cat_Status"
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



























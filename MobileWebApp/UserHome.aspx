<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UserHome.aspx.cs" Inherits="MobileWebApp.UserHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <style>
        .feedback-container {
            text-align: center;
            margin: 30px 0;
        }

        .feedback-btn {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 12px 30px;
            font-size: 16px;
            font-weight: bold;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        .feedback-btn:hover {
            background-color: #0056b3;
            transform: scale(1.05);
        }
    </style>



    <asp:DataList ID="DataList1" runat="server" RepeatColumns="4">

    <ItemTemplate>

        <div style="width:250px; margin:20px; text-align:center;">

            <asp:ImageButton ID="CatImage" runat="server"
                ImageUrl='<%# Eval("Cat_Img") %>'
                Width="200px"
                Height="150px" CommandArgument='<%# Eval("Cat_Id") %>' OnCommand="CatImage_Command" />

            <br />

            <asp:Label ID="CatName" runat="server"
                Text='<%# Eval("Cat_Name") %>'
                Font-Bold="true">
            </asp:Label>

            <br />

            <asp:Label ID="CatDesc" runat="server"
                Text='<%# Eval("Cat_Desc") %>'>
            </asp:Label>

        </div>

    </ItemTemplate>

</asp:DataList>

    <br />

   <div class="feedback-container">

    <asp:Button ID="btnFeedback"
        runat="server"
        Text="💬 Send Feedback"
        CssClass="feedback-btn"
        PostBackUrl="~/Feedback.aspx" />

  </div>

</asp:Content>

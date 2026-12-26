<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="ViewAllProducts.aspx.cs" Inherits="MobileWebApp.ViewAllProducts" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:DataList ID="DataList1" runat="server" RepeatColumns="4">
    <ItemTemplate>
        <div style="width:220px; margin:25px; padding:20px; text-align:center;  border-radius:6px; box-shadow:0px 5px 10px #cccccc; background-color:#fff3e0;">


        <asp:ImageButton ID="ImageButton1" runat="server"
            ImageUrl='<%# Eval("Prod_Img") %>'
            Width="150px"
            Height="150px" CommandArgument='<%# Eval("Prod_Id") %>' OnCommand="ImageButton1_Command" />

        <br />

        <asp:Label ID="Label1" runat="server"
            Text='<%# Eval("Prod_Name") %>'>
        </asp:Label>

        <br />

        <asp:Label ID="Label2" runat="server"
            Text='<%# Eval("Prod_Price") %>'>
        </asp:Label>

        <br />

        <asp:Label ID="Label3" runat="server"
            Text='<%# Eval("Prod_Desc") %>'>
        </asp:Label>

    </div>

    </ItemTemplate>
</asp:DataList>
</asp:Content>

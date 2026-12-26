<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="Feedback.aspx.cs"
    Inherits="MobileWebApp.Feedback" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="head"
    runat="server">

    <style>
        .feedback-box {
            width: 500px;
            margin: 50px auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0px 5px 20px rgba(0,0,0,0.15);
        }

        .feedback-title {
            text-align: center;
            color: #007bff;
            margin-bottom: 25px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        .form-control {
            width: 100%;
            padding: 10px;
            margin-bottom: 18px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
        }

        .feedback-btn {
            width: 100%;
            padding: 12px;
            background-color: #007bff;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .feedback-btn:hover {
            background-color: #0056b3;
        }

        .msg {
            display: block;
            text-align: center;
            margin-top: 15px;
            font-weight: bold;
        }
    </style>

</asp:Content>


<asp:Content ID="Content2"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

    <div class="feedback-box">

        <h2 class="feedback-title">Send Feedback</h2>

        <asp:Label ID="lblProduct"
            runat="server"
            Text="Product ID"
            CssClass="form-label">
        </asp:Label>

        <asp:TextBox ID="txtProdId"
            runat="server"
            CssClass="form-control">
        </asp:TextBox>


        <asp:Label ID="lblFeedback"
            runat="server"
            Text="Feedback"
            CssClass="form-label">
        </asp:Label>

        <asp:TextBox ID="txtFeedback"
            runat="server"
            TextMode="MultiLine"
            Rows="5"
            CssClass="form-control">
        </asp:TextBox>


        <asp:Button ID="btnSend"
            runat="server"
            Text="Send Feedback"
            CssClass="feedback-btn"
            OnClick="btnSend_Click" />

        <asp:Label ID="lblMsg"
            runat="server"
            CssClass="msg">
        </asp:Label>

    </div>

</asp:Content>
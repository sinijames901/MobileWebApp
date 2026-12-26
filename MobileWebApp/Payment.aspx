<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master"
    AutoEventWireup="true"
    CodeBehind="Payment.aspx.cs"
    Inherits="MobileWebApp.Payment"
        UnobtrusiveValidationMode="None" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="head"
    runat="server">
</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="ContentPlaceHolder1"
    runat="server">

<style>
    .payment-container {
        width: 600px;
        margin: 40px auto;
        font-family: Arial, sans-serif;
    }

    .account-panel,
    .payment-panel {
        background: #ffffff;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.12);
        margin-bottom: 25px;
        border: 1px solid #e5e5e5;
    }

    .panel-title {
        font-size: 24px;
        font-weight: bold;
        color: #198754;
        margin-bottom: 25px;
        text-align: center;
    }

    .form-group {
        margin-bottom: 18px;
    }

    .form-label {
        display: block;
        font-size: 15px;
        font-weight: 600;
        color: #333;
        margin-bottom: 7px;
    }

    .form-input {
        width: 100%;
        padding: 11px 13px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 15px;
        box-sizing: border-box;
        outline: none;
    }

    .form-input:focus {
        border-color: #198754;
        box-shadow: 0 0 4px rgba(25,135,84,0.25);
    }

    /* Validation */
    .validation-error {
        display: block;
        color: #dc3545;
        font-size: 13px;
        margin-top: 5px;
        font-weight: 500;
    }

    .btn-account,
    .btn-pay {
        border: none;
        padding: 11px 25px;
        border-radius: 6px;
        font-size: 15px;
        font-weight: 600;
        cursor: pointer;
        color: white;
        margin-top: 8px;
    }

    .btn-account {
        background-color: #198754;
    }

    .btn-account:hover {
        background-color: #146c43;
    }

    .btn-pay {
        background-color: #0d6efd;
        width: 100%;
    }

    .btn-pay:hover {
        background-color: #0b5ed7;
    }

    .message {
        display: block;
        margin: 12px 0;
        font-size: 14px;
        font-weight: 600;
    }

    .payment-icon {
        text-align: center;
        font-size: 40px;
        margin-bottom: 10px;
    }
</style>


<div class="payment-container">

    <!-- PANEL 1 : ACCOUNT DETAILS -->

    <asp:Panel ID="pnlAccount"
        runat="server"
        CssClass="account-panel">

        <div class="panel-title">
            Account Details
        </div>


        <!-- ACCOUNT NUMBER -->

        <div class="form-group">

            <asp:Label ID="lblAccountNumber"
                runat="server"
                Text="Account Number"
                CssClass="form-label">
            </asp:Label>

            <asp:TextBox ID="txtAccountNumber"
                runat="server"
                CssClass="form-input"
                MaxLength="10"
                AutoPostBack="true"
                OnTextChanged="txtAccountNumber_TextChanged">
            </asp:TextBox>


            <!-- Required -->

            <asp:RequiredFieldValidator
                ID="rfvAccountNumber"
                runat="server"
                ControlToValidate="txtAccountNumber"
                ErrorMessage="Account number is required."
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>


            <!-- Exactly 10 digits -->

            <asp:RegularExpressionValidator
                ID="revAccountNumber"
                runat="server"
                ControlToValidate="txtAccountNumber"
                ValidationExpression="^[0-9]{10}$"
                ErrorMessage="Account number must contain exactly 10 digits."
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RegularExpressionValidator>

        </div>


        <!-- ACCOUNT TYPE -->

        <div class="form-group">

            <asp:Label ID="lblAccountType"
                runat="server"
                Text="Account Type"
                CssClass="form-label">
            </asp:Label>

            <asp:TextBox ID="txtAccountType"
                runat="server"
                CssClass="form-input">
            </asp:TextBox>


            <asp:RequiredFieldValidator
                ID="rfvAccountType"
                runat="server"
                ControlToValidate="txtAccountType"
                ErrorMessage="Account type is required."
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>


            <!-- Only letters -->

            <asp:RegularExpressionValidator
                ID="revAccountType"
                runat="server"
                ControlToValidate="txtAccountType"
                ValidationExpression="^[A-Za-z ]+$"
                ErrorMessage="Account type should contain only letters."
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RegularExpressionValidator>

        </div>


        <!-- BALANCE -->

        <div class="form-group">

            <asp:Label ID="lblBalance"
                runat="server"
                Text="Balance Amount"
                CssClass="form-label">
            </asp:Label>

            <asp:TextBox ID="txtBalance"
                runat="server"
                CssClass="form-input">
            </asp:TextBox>


            <asp:RequiredFieldValidator
                ID="rfvBalance"
                runat="server"
                ControlToValidate="txtBalance"
                ErrorMessage="Balance amount is required."
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>


            <!-- Decimal validation -->

            <asp:RegularExpressionValidator
                ID="revBalance"
                runat="server"
                ControlToValidate="txtBalance"
                ValidationExpression="^\d+(\.\d{1,2})?$"
                ErrorMessage="Enter a valid amount. Example: 5000.00"
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RegularExpressionValidator>

        </div>


        <asp:Label ID="lblAccountMessage"
            runat="server"
            CssClass="message">
        </asp:Label>


        <asp:Button ID="btnAccount"
            runat="server"
            Text="Save Account"
            CssClass="btn-account"
            OnClick="btnAccount_Click" />

    </asp:Panel>


    <!-- PANEL 2 : PAYMENT -->

    <asp:Panel ID="pnlPayment"
        runat="server"
        Visible="true"
        CssClass="payment-panel">

        <div class="payment-icon">
            💳
        </div>

        <div class="panel-title">
            Payment Details
        </div>


        <!-- PAYMENT ACCOUNT NUMBER -->

        <div class="form-group">

            <asp:Label ID="lblPaymentAccountNumber"
                runat="server"
                Text="Account Number"
                CssClass="form-label">
            </asp:Label>

            <asp:TextBox ID="txtPaymentAccountNumber"
                runat="server"
                CssClass="form-input"
                MaxLength="10">
            </asp:TextBox>


            <asp:RequiredFieldValidator
                ID="rfvPaymentAccountNumber"
                runat="server"
                ControlToValidate="txtPaymentAccountNumber"
                ErrorMessage="Account number is required."
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RequiredFieldValidator>


            <asp:RegularExpressionValidator
                ID="revPaymentAccountNumber"
                runat="server"
                ControlToValidate="txtPaymentAccountNumber"
                ValidationExpression="^[0-9]{10}$"
                ErrorMessage="Account number must contain exactly 10 digits."
                CssClass="validation-error"
                Display="Dynamic">
            </asp:RegularExpressionValidator>

        </div>


        <!-- PAY BUTTON -->

        <asp:Button ID="btnPay"
            runat="server"
            Text="Pay Now"
            CssClass="btn-pay"
            OnClick="btnPay_Click" />


        <asp:Label ID="lblPaymentMessage"
            runat="server"
            CssClass="message">
        </asp:Label>

    </asp:Panel>

</div>

</asp:Content>
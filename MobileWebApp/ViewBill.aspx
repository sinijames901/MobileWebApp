<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewBill.aspx.cs" Inherits="MobileWebApp.ViewBill" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>View Bill</title>

    <style>
        body {
            font-family: Arial;
            background-color: #f5f5f5;
        }

        .bill-container {
            width: 80%;
            margin: 40px auto;
            background-color: white;
            padding: 30px;
            box-shadow: 0 0 10px #ccc;
        }

        .bill-header {
            text-align: center;
            margin-bottom: 25px;
        }

        .bill-header h1 {
            color: #198754;
        }

        .bill-info {
            margin-bottom: 20px;
            font-size: 16px;
        }

        .bill-grid {
            width: 100%;
            border-collapse: collapse;
        }

        .bill-grid th {
            background-color: #198754;
            color: white;
            padding: 12px;
        }

        .bill-grid td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: center;
        }

        .total {
            text-align: right;
            font-size: 20px;
            font-weight: bold;
            margin-top: 20px;
            color: #198754;
        }

       /* .btn-print,btn-pay {
            background-color: #198754;
            color: white;
            border: none;
            padding: 10px 20px;
            cursor: pointer;
            border-radius: 5px;
        }*/

       .btn-print,
.btn-pay {
    background-color: #198754;
    color: white;
    border: none;
    padding: 10px 20px;
    cursor: pointer;
    border-radius: 5px;
    margin: 0 10px;
}
    </style>

</head>

<body>

<form id="form1" runat="server">

    <div class="bill-container">

        <div class="bill-header">
            <h1>INVOICE / BILL</h1>
            <p>Online Shopping System</p>
        </div>

        <div class="bill-info">

            <asp:Label ID="lblBillId" runat="server"></asp:Label>
            <br />

            <asp:Label ID="lblBillDate" runat="server"></asp:Label>
            <br />

            <asp:Label ID="lblUserId" runat="server"></asp:Label>

        </div>

        <asp:GridView ID="GridView1"
            runat="server"
            AutoGenerateColumns="False"
            CssClass="bill-grid">

            <Columns>

                <asp:BoundField
                    DataField="Prod_Name"
                    HeaderText="Product Name" />

                <asp:BoundField
                    DataField="Quantity"
                    HeaderText="Quantity" />

                <asp:BoundField
                    DataField="Prod_Price"
                    HeaderText="Price" />

                <asp:BoundField
                    DataField="SubTotal"
                    HeaderText="Subtotal" />

            </Columns>

        </asp:GridView>

        <div class="total">

            <asp:Label
                ID="lblGrandTotal"
                runat="server">
            </asp:Label>

        </div>

        <br />

        <div style="text-align:center;">

           <%-- <asp:Button
                ID="btnPrint"
                runat="server"
                Text="Print Bill"
                CssClass="btn-print"
                OnClientClick="window.print(); return false;" />--%>

            <asp:Button
        ID="btnPay"
        runat="server"
        Text="Pay Now"
        CssClass="btn-pay"
        OnClick="btnPay_Click" />

        </div>

    </div>

</form>

</body>
</html>
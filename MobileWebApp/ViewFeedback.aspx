<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ViewFeedback.aspx.cs"
    Inherits="MobileWebApp.ViewFeedback" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <title>View Feedback</title>

    <style>

        .feedback-grid {
            width: 100%;
            border-collapse: collapse;
        }

        .feedback-grid th {
            background-color: #4a69bd;
            color: white;
            padding: 15px;
            text-align: center;
        }

        .feedback-grid td {
            padding: 14px;
            border-bottom: 1px solid #ddd;
            text-align: center;
        }

        .message {
            text-align: left !important;
            max-width: 400px;
        }

        .date {
            white-space: nowrap;
        }

        .reply-btn {
            background-color: #4a69bd;
            color: white;
            border: none;
            padding: 9px 20px;
            border-radius: 6px;
            cursor: pointer;
        }

        .reply-btn:hover {
            background-color: #344f9c;
        }


        /* =========================
   REPLY PANEL
========================= */

.reply-panel {
    width: 600px;
    margin: 35px auto;
    background-color: white;
    border: 1px solid #ddd;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.12);
    overflow: hidden;
}

/* Panel Header */

.reply-title {
    background-color: #4a69bd;
    color: white;
    padding: 17px 22px;
    font-size: 20px;
    font-weight: bold;
}

/* Form */

.mail-form {
    padding: 25px;
}

.form-row {
    margin-bottom: 20px;
}

.form-row label {
    display: block;
    font-size: 14px;
    font-weight: bold;
    color: #333;
    margin-bottom: 8px;
}

/* TextBox */

.mail-input {
    width: 100%;
    padding: 11px 12px;
    border: 1px solid #ccd2da;
    border-radius: 6px;
    font-family: Arial, sans-serif;
    font-size: 14px;
    color: #333;
    background-color: white;
    outline: none;
}

.mail-input:focus {
    border-color: #4a69bd;
}

/* Readonly fields */

.mail-input[readonly] {
    background-color: #f5f6f8;
    color: #666;
}

/* Reply Message */

.reply-textarea {
    width: 100%;
    padding: 11px 12px;
    border: 1px solid #ccd2da;
    border-radius: 6px;
    font-family: Arial, sans-serif;
    font-size: 14px;
    color: #333;
    resize: vertical;
    outline: none;
}

.reply-textarea:focus {
    border-color: #4a69bd;
}

/* Buttons */

.button-area {
    margin-top: 25px;
    text-align: right;
}

/* Send */

.send-btn {
    background-color: #28a745;
    color: white;
    border: none;
    padding: 11px 22px;
    border-radius: 6px;
    cursor: pointer;
    font-size: 14px;
    font-weight: bold;
}

.send-btn:hover {
    background-color: #218838;
}

/* Cancel */

.cancel-btn {
    background-color: #6c757d;
    color: white;
    border: none;
    padding: 11px 22px;
    border-radius: 6px;
    cursor: pointer;
    font-size: 14px;
    font-weight: bold;
    margin-left: 8px;
}

.cancel-btn:hover {
    background-color: #5a6268;
}
    </style>

</head>

<body>

    <form id="form1" runat="server">

        <div>

            <asp:GridView
                ID="gvFeedback"
                runat="server"
                AutoGenerateColumns="False"
                CssClass="feedback-grid"
                EmptyDataText="No active feedback available">

                <Columns>

                    <asp:BoundField
                        DataField="Prod_Id"
                        HeaderText="Product ID" />

                    <asp:BoundField
                        DataField="User_Name"
                        HeaderText="Username" />

                    <asp:BoundField
                        DataField="User_Email"
                        HeaderText="Email" />

                    <asp:BoundField
                        DataField="Fieldback_Msg"
                        HeaderText="Feedback"
                        ItemStyle-CssClass="message" />

                    <asp:BoundField
                        DataField="Fieldback_Date"
                        HeaderText="Date"
                        DataFormatString="{0:dd-MM-yyyy}"
                        ItemStyle-CssClass="date" />

                    <asp:TemplateField HeaderText="Action">

                        <ItemTemplate>

                            <asp:Button
                                ID="btnReply"
                                runat="server"
                                Text="Reply"
                                CssClass="reply-btn"
                                CommandArgument='<%# Eval("User_Id") + "," + Eval("Prod_Id") %>'
                                OnClick="btnReply_Click" />

                        </ItemTemplate>

                    </asp:TemplateField>

                </Columns>

            </asp:GridView>


            <asp:Panel
    ID="pnlReply"
    runat="server"
    CssClass="reply-panel"
    Visible="false">

    <div class="reply-title">
        Reply to Customer
    </div>

    <div class="mail-form">

        <div class="form-row">

    <label>To Address</label>

    <asp:TextBox
        ID="txtTo"
        runat="server"
        CssClass="mail-input">
    </asp:TextBox>

</div>

<div class="form-row">

    <label>From Address</label>

    <asp:TextBox
        ID="txtFrom"
        runat="server"
        CssClass="mail-input">
    </asp:TextBox>

</div>

        <div class="form-row">

            <label>Subject</label>

            <asp:TextBox
                ID="txtSubject"
                runat="server"
                CssClass="mail-input">
            </asp:TextBox>

        </div>

        <div class="form-row">

            <label>Reply Message</label>

            <asp:TextBox
                ID="txtReply"
                runat="server"
                CssClass="reply-textarea"
                TextMode="MultiLine"
                Rows="6">
            </asp:TextBox>

        </div>

        <div class="button-area">

            <asp:Button
                ID="btnSendReply"
                runat="server"
                Text="Send Reply"
                CssClass="send-btn"
                OnClick="btnSendReply_Click" />

            <asp:Button
                ID="btnCancel"
                runat="server"
                Text="Cancel"
                CssClass="cancel-btn"
                OnClick="btnCancel_Click" />

        </div>

    </div>

</asp:Panel>



        </div>

    </form>

</body>

</html>
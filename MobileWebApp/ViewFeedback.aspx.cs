using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Net.Mail;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class ViewFeedback : System.Web.UI.Page
    {

        ConnectionClass obj = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string qry = "SELECT f.*, " +
                              "u.User_Name, u.User_Email " +
                              "FROM FieldbackTable f " +
                              "INNER JOIN UserTable u ON f.User_Id = u.User_Id " +
                              "WHERE f.Fieldback_Status='active'";

                DataSet ds = obj.fn_Adapter_DataSet(qry);

                gvFeedback.DataSource = ds;
                gvFeedback.DataBind();
            }
        }

        protected void btnReply_Click(object sender, EventArgs e)
        {
            pnlReply.Visible = true;


            //Button btn = (Button)sender;

            //// Get User_Id from the clicked row
            //string userid = btn.CommandArgument;

            //// Store selected row User_Id
            //Session["ReplyUserId"] = userid;


            Button btn = (Button)sender;

            string[] ids = btn.CommandArgument.Split(',');

            Session["ReplyUserId"] = ids[0];
            Session["ReplyProdId"] = ids[1];


        }

        public static void SendEmail2(string yourName, string yourGmailUserName, string yourGmailPassword, string toName, string toEmail, string subject, string body)

        {
            string to = toEmail; //To address    
            string from = yourGmailUserName; //From address    
            MailMessage message = new MailMessage(from, to);

            string mailbody = body;
            message.Subject = subject;
            message.Body = mailbody;
            message.BodyEncoding = Encoding.UTF8;
            message.IsBodyHtml = true;
            SmtpClient client = new SmtpClient("smtp.gmail.com", 587); //Gmail smtp    
            System.Net.NetworkCredential basicCredential1 = new
            System.Net.NetworkCredential(yourGmailUserName, yourGmailPassword);
            client.EnableSsl = true;
            client.UseDefaultCredentials = true;
            client.Credentials = basicCredential1;
            try
            {
                client.Send(message);
            }

            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void btnSendReply_Click(object sender, EventArgs e)
        {
            string toEmail = txtTo.Text;
            string fromEmail = txtFrom.Text;
            string subject = txtSubject.Text;
            string replyMessage = txtReply.Text;

            // Send Email
            SendEmail2(
                "Admin",
                fromEmail,
                "ozus mhjt eyxv qkyk",
                "",
                toEmail,
                subject,
                replyMessage
            );


            //string userid = Session["ReplyUserId"].ToString();

            //string str = "UPDATE FieldbackTable SET Replay_Msg = '" + txtReply.Text +
            //             "', Fieldback_Status = 'Inactive' WHERE User_Id = " + userid;


            //obj.fn_ExeNonQuery(str);



            string userid = Session["ReplyUserId"].ToString();
            string prodid = Session["ReplyProdId"].ToString();

            string str = "UPDATE FieldbackTable SET Replay_Msg = '" + txtReply.Text +
                         "', Fieldback_Status = 'Inactive' " +
                         "WHERE User_Id = " + userid +
                         " AND Prod_Id = " + prodid;

            obj.fn_ExeNonQuery(str);

            txtReply.Text = "";
            pnlReply.Visible = false;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            txtReply.Text = "";
            pnlReply.Visible = false;
        }
    }
}
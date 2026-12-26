using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class Payment : System.Web.UI.Page
    {
        ConnectionClass connection = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void txtAccountNumber_TextChanged(object sender, EventArgs e)
        {

        }

        //protected void btnAccount_Click(object sender, EventArgs e)
        //{

        //}


        // SAVE ACCOUNT
        protected void btnAccount_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string accno = txtAccountNumber.Text;
                string acctype = txtAccountType.Text;
                string balance = txtBalance.Text;

                string checkqry =
                    "select count(*) from AccountTable " +
                    "where AccountNumber = '" + accno + "'";

                string count =
                    connection.fn_ExeScalar(checkqry);

                if (Convert.ToInt32(count) > 0)
                {
                    lblAccountMessage.Text =
                        "Account already exists";
                    
                    return;
                }

                int userId = Convert.ToInt32(Session["regId"]);

                string qry =
                      "INSERT INTO AccountTable " +
                       "(User_Id, AccountNumber, AccountType, BalanceAmount) " +
                       "VALUES(" + userId + ",'" +
                       accno + "','" +
                       acctype + "'," +
                       balance + ")";

                int i = connection.fn_ExeNonQuery(qry);

                if (i > 0)
                {
                    lblAccountMessage.Text =
                        "Account saved successfully";
                }
                else
                {
                    lblAccountMessage.Text =
                        "Account saving failed";
                }
            }
        }
        protected void btnPay_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["regId"]);

            ConnectionClass connection = new ConnectionClass();

            // Get GrandTotal
            string billQuery = "SELECT GrandTotal FROM BillTable " +
                               "WHERE User_Id = " + userId;

            string total = connection.fn_ExeScalar(billQuery);

            decimal grandTotal = Convert.ToDecimal(total);
            string accountNumber = txtPaymentAccountNumber.Text;


            MobileAppAccountBalanceService.ServiceClient obj = new MobileAppAccountBalanceService.ServiceClient();
            string bal = obj.CheckBalanceAmnt(accountNumber);

            decimal balanceAmount = Convert.ToDecimal(bal);

            // Compare balance
            if (grandTotal <= balanceAmount)
            {
                decimal remainingBalance = balanceAmount - grandTotal;

                //string updateQuery = "UPDATE AccountTable " +
                //                     "SET BalanceAmount = " + remainingBalance +
                //                     " WHERE AccountNumber = '" +
                //                     txtPaymentAccountNumber.Text + "'";

                decimal balance = obj.UpdateBalance(accountNumber, remainingBalance);

                lblPaymentMessage.Text = "Payment successful.";
            }
            else
            {
                lblPaymentMessage.Text = "Insufficient balance.";
            }

            List<int> lstpdtid = new List<int>();

            string qry = "select Prod_Id from OrderTable " +
                         "where User_Id=" + userId + " and Order_Status='order'";

            SqlDataReader dr = connection.fn_ExeReader(qry);

            while (dr.Read())
            {
                int pid = Convert.ToInt32(dr["Prod_Id"]);

                lstpdtid.Add(pid);
            }

            dr.Close();


            foreach (int pid in lstpdtid)
            {
                // 1. Change order status from order to paid
                string qry1 = "update OrderTable set Order_Status='paid' " +
                              "where User_Id=" + userId +
                              " and Order_Status='order' " +
                              " and Prod_Id=" + pid;

                connection.fn_ExeNonQuery(qry1);


                // 2. Get old stock
                string qry2 = "select Prod_Stock from ProdTable " +
                              "where Prod_Id=" + pid;

                int oldstock = Convert.ToInt32(connection.fn_ExeScalar(qry2));


                // 3. Get quantity
                string qry3 = "select Quantity from OrderTable " +
                              "where User_Id=" + userId +
                              " and Order_Status='paid' " +
                              " and Prod_Id=" + pid;

                int quantity = Convert.ToInt32(connection.fn_ExeScalar(qry3));

                // 4. Calculate new stock
                int newstock = oldstock - quantity;

                // 5. Update product stock
                string qry4 = "update ProdTable set Prod_Stock=" + newstock +
                              " where Prod_Id=" + pid;

                connection.fn_ExeNonQuery(qry4);
            }

        }
    }
}
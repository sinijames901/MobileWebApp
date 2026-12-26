using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class ViewBill : System.Web.UI.Page
    {
        ConnectionClass connection = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBill();
            }
        }

        private void LoadBill()
        {
            int userId = Convert.ToInt32(Session["regId"]);

            string billQuery = "SELECT * FROM BillTable " +
                   "WHERE User_Id = " + userId;

            SqlDataReader dr = connection.fn_ExeReader(billQuery);

            if (dr.Read())
            {
                lblBillId.Text = "Bill No: " + dr["Bill_Id"].ToString();

                lblGrandTotal.Text = "Grand Total: ₹ " +
                                     dr["GrandTotal"].ToString();

                lblBillDate.Text = "Bill Date: " +
                                   Convert.ToDateTime(dr["BillDate"])
                                   .ToString("dd-MM-yyyy");
            }

            dr.Close();

            lblUserId.Text = "User ID: " + userId;

            // Get ordered products
            string orderQuery = "SELECT p.Prod_Name, " +
                                "o.Quantity, " +
                                "p.Prod_Price, " +
                                "o.SubTotal " +
                                "FROM OrderTable o " +
                                "INNER JOIN ProdTable p " +
                                "ON o.Prod_Id = p.Prod_Id " +
                                "WHERE o.User_Id = " + userId +
                                " AND o.Order_Status = 'order'";

            SqlDataReader dr1 = connection.fn_ExeReader(orderQuery);

            GridView1.DataSource = dr1;
            GridView1.DataBind();

            dr1.Close();
        }

        protected void btnPay_Click(object sender, EventArgs e)
        {
            Response.Redirect("Payment.aspx");
        }
    }
}

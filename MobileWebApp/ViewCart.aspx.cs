using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class AddToCart : System.Web.UI.Page
    {
        ConnectionClass connection = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                Display_Grid();
            }
        }

        public void Display_Grid()
        {
            int userId = Convert.ToInt32(Session["regId"]);

            string qry = @"SELECT 
                        p.Prod_Name,
                        p.Prod_Img,
                        c.Quantity,
                        c.Subtotal,
                        c.Cart_Id
                       FROM ProdTable p
                       INNER JOIN CartTable c
                       ON p.Prod_Id = c.Prod_Id
                       WHERE c.User_Id = " + userId;


            DataSet ds = connection.fn_Adapter_DataSet(qry);

            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            Display_Grid();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            Display_Grid();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;

            int getId = Convert.ToInt32(GridView1.DataKeys[i].Value);

            TextBox txtQuantity = (TextBox)GridView1.Rows[i].Cells[2].Controls[0];

            TextBox txtSubTotal = (TextBox)GridView1.Rows[i].Cells[3].Controls[0];

            string strUp = "UPDATE CartTable SET " +
                           "Quantity = '" + txtQuantity.Text + "', " +
                           "Subtotal = '" + txtSubTotal.Text + "' " +
                           "WHERE Cart_Id = " + getId;

            connection.fn_ExeNonQuery(strUp);

            GridView1.EditIndex = -1;

            Display_Grid();
        }



        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int cart_id = Convert.ToInt32(GridView1.DataKeys[i].Value);

            string qry = "DELETE FROM CartTable WHERE Cart_Id = " + cart_id;

            connection.fn_ExeNonQuery(qry);

            Display_Grid();
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["regId"]);

            // Get all product IDs from active cart
            string prodId = "SELECT Prod_Id FROM CartTable " +
                            "WHERE User_Id = " + userId + " AND Cart_Status = 1";

            SqlDataReader dr = connection.fn_ExeReader(prodId);

            List<int> pdtIdList = new List<int>();

            while (dr.Read())
            {
                pdtIdList.Add(Convert.ToInt32(dr["Prod_Id"]));
            }

            dr.Close();

            // Insert each cart item into OrderTable
            foreach (int prdId in pdtIdList)
            {
                // Get quantity and subtotal
                string quanSub = "SELECT Quantity, SubTotal FROM CartTable " +
                                 "WHERE Prod_Id = " + prdId +
                                 " AND User_Id = " + userId +
                                 " AND Cart_Status = 1";

                SqlDataReader dr1 = connection.fn_ExeReader(quanSub);

                int quantity = 0;
                int subTotal = 0;

                if (dr1.Read())
                {
                    quantity = Convert.ToInt32(dr1["Quantity"]);
                    subTotal = Convert.ToInt32(dr1["SubTotal"]);
                }

                dr1.Close();

                // Insert into OrderTable
                string insOrdTable = "INSERT INTO OrderTable " +
                                     "(User_Id, Prod_Id, Quantity, SubTotal, Order_Date, Order_Status) " +
                                     "VALUES (" +
                                     userId + ", " +
                                     prdId + ", " +
                                     quantity + ", " +
                                     subTotal + ", " +
                                     "GETDATE(), " +
                                     "'order')";

                connection.fn_ExeNonQuery(insOrdTable);

                // Update CartTable
                string updCartTab = "UPDATE CartTable SET Cart_Status = 0 " +
                                    "WHERE Prod_Id = " + prdId +
                                    " AND User_Id = " + userId +
                                    " AND Cart_Status = 1";

                connection.fn_ExeNonQuery(updCartTab);
            }

            // Calculate grand total
            string grandTotalQuery = "SELECT ISNULL(SUM(SubTotal), 0) " +
                                     "FROM OrderTable " +
                                     "WHERE User_Id = " + userId +
                                     " AND Order_Status = 'order'";

            int grandTot = Convert.ToInt32(
                connection.fn_ExeScalar(grandTotalQuery)
            );

            // Insert into BillTable
            string insBillTab = "INSERT INTO BillTable " +
                                "(User_Id, GrandTotal,BillDate) " +
                                "VALUES (" +
                                userId + ", " +
                                grandTot + ", " +
                                "GETDATE())";

            connection.fn_ExeNonQuery(insBillTab);

            Response.Redirect("ViewBill.aspx");
        }
    }
}

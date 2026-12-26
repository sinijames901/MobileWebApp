using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class ViewSingleProduct : System.Web.UI.Page
    {
        ConnectionClass connection = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //string qry = "select Prod_Img, Prod_Name, Prod_Desc, Prod_Price, Prod_Stock from ProdTable where Prod_Id=" + Session["pro_Id"];

                string qry = "select * from ProdTable where Prod_Id=" + Session["pro_Id"];

                SqlDataReader dr = connection.fn_ExeReader(qry);

                if (dr.Read())
                {
                    ProductImage.ImageUrl = dr["Prod_Img"].ToString();

                    ProductName.Text = dr["Prod_Name"].ToString();

                    ProductDescription.Text = dr["Prod_Desc"].ToString();

                    ProductPrice.Text = "₹ " + dr["Prod_Price"].ToString();

                    ddlQuantity.Items.Clear();

                    int stock = Convert.ToInt32(dr["Prod_Stock"]);

                    for (int i = 1; i <= stock; i++)
                    {
                        ddlQuantity.Items.Add(i.ToString());
                    }
                }
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            int prodId = Convert.ToInt32(Session["pro_Id"]);
            int userId = Convert.ToInt32(Session["regId"]);

            int quantity = Convert.ToInt32(ddlQuantity.SelectedValue);

            string qry = "select Prod_Price from ProdTable where Prod_Id=" + prodId;

            SqlDataReader dr = connection.fn_ExeReader(qry);

            if (dr.Read())
            {
                decimal price = Convert.ToDecimal(dr["Prod_Price"]);
                decimal subtotal = price * quantity;

                string insert = "insert into CartTable " +
                                "(Prod_Id, User_Id, Quantity, SubTotal, Cart_Date, Cart_Status) " +
                                "values (" +
                                prodId + "," +
                                userId + "," +
                                quantity + "," +
                                subtotal + ",GETDATE(),1)";

                connection.fn_ExeNonQuery(insert);
            }

            //Response.Redirect("ViewCart.aspx");
        }

        protected void btnContinue_Click(object sender, EventArgs e)
        {
           Response.Redirect("UserHome.aspx");
        }

        protected void btnViewCart_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewCart.aspx");
        }
    }
}
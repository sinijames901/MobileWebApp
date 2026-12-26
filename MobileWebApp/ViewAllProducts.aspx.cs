using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class ViewAllProducts : System.Web.UI.Page
    {
        ConnectionClass connection = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string selProd = "select * from ProdTable where Cat_Id = " + Session["catId"] + " and Prod_Status = 'Available'";

                DataSet ds = connection.fn_Adapter_DataSet(selProd);

                DataList1.DataSource = ds;
                DataList1.DataBind();
            }
        }

        protected void ImageButton1_Command(object sender, CommandEventArgs e)
        {
            int proId = Convert.ToInt32(e.CommandArgument);
            Session["pro_Id"] = proId;
            Response.Redirect("ViewSingleProduct.aspx");
        }
    }
}
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class UserHome : System.Web.UI.Page
    {
        ConnectionClass connection = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string sel = "select * from CategoryTable where Cat_Status = 'Available'";

                DataSet ds = connection.fn_Adapter_DataSet(sel);

                DataList1.DataSource = ds;
                DataList1.DataBind();
            }
        }

        protected void CatImage_Command(object sender, CommandEventArgs e)
        {
            int catId = Convert.ToInt32(e.CommandArgument);
            Session["catId"] = catId;
            Response.Redirect("ViewAllProducts.aspx");
        }
    }
}
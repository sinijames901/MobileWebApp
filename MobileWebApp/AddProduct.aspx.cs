using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class AddProduct : System.Web.UI.Page
    {
        ConnectionClass connection = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {

                string str = "select Cat_Id,Cat_Name from CategoryTable";
                DataSet ds = connection.fn_Adapter_DataSet(str);

                ddlCategory.DataSource = ds;
                ddlCategory.DataTextField = "Cat_Name";
                ddlCategory.DataValueField = "Cat_Id";
                ddlCategory.DataBind();
            }
        }

        protected void btnAddProduct_Click(object sender, EventArgs e)
        {
            string path = "~/ProductImages/" + fuProdImage.FileName; //path
            fuProdImage.SaveAs(MapPath(path));

            string str = "insert into ProdTable values('" + ddlCategory.SelectedItem.Value + "','" + txtProdName.Text + "'," + txtProdPrice.Text + ",'" + path + "','" + txtProdDes.Text + "'," + txtProdStock.Text + ",'Available')";


            int o = connection.fn_ExeNonQuery(str);
            if (o == 1)
            {
                Response.Redirect("EditProduct.aspx");
            }

        }
    }
}
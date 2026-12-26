using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class EditProduct : System.Web.UI.Page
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
            string str = "select * from ProdTable";
            DataSet ds = connection.fn_Adapter_DataSet(str);
            gvProduct.DataSource = ds;
            gvProduct.DataBind();
        }

        protected void gvProduct_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvProduct.EditIndex = e.NewEditIndex;
            Display_Grid();
        }

        protected void gvProduct_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvProduct.EditIndex = -1;
            Display_Grid();
        }

        protected void gvProduct_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getId = Convert.ToInt32(gvProduct.DataKeys[i].Value);


            TextBox txtDesc = (TextBox)gvProduct.Rows[i].Cells[4].Controls[0];
            TextBox txtStatus = (TextBox)gvProduct.Rows[i].Cells[6].Controls[0];

            FileUpload fuImage = (FileUpload)gvProduct.Rows[i].FindControl("fuProductImage");

            string imagePath = "";

            if (fuImage.HasFile)
            {
                imagePath = "~/ProductImages/" + fuImage.FileName;

                fuImage.SaveAs(Server.MapPath(imagePath));

                string strUp = "UPDATE ProdTable SET " +
                               "Prod_Desc = '" + txtDesc.Text + "', " +
                               "Prod_Img = '" + imagePath + "', " +
                               "Prod_Status = '" + txtStatus.Text + "' " +
                               "WHERE Prod_Id = " + getId;

                connection.fn_ExeNonQuery(strUp);
            }
            else
            {
                string strUp = "UPDATE ProdTable SET " +
                               "Prod_Desc = '" + txtDesc.Text + "', " +
                               "Prod_Status = '" + txtStatus.Text + "' " +
                               "WHERE Prod_Id = " + getId;

                connection.fn_ExeNonQuery(strUp);
            }
            gvProduct.EditIndex = -1;
            Display_Grid();
        }
    }
}
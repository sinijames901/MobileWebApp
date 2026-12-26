using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class EditCategory : System.Web.UI.Page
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
            string str = "select * from CategoryTable";
            DataSet ds = connection.fn_Adapter_DataSet(str);
            gvCategory.DataSource = ds;
            gvCategory.DataBind();
        }

        protected void gvCategory_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvCategory.EditIndex = e.NewEditIndex;
            Display_Grid();
        }

        protected void gvCategory_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvCategory.EditIndex = -1;
            Display_Grid();
        }

        protected void gvCategory_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getId = Convert.ToInt32(gvCategory.DataKeys[i].Value);


            //TextBox txtName = (TextBox)gvCategory.Rows[i].Cells[1].Controls[0];
            TextBox txtDesc = (TextBox)gvCategory.Rows[i].Cells[2].Controls[0];
            TextBox txtStatus = (TextBox)gvCategory.Rows[i].Cells[4].Controls[0];

            //string strUp = "UPDATE CategoryTable SET " +
            //               //"Cat_Name = '" + txtName.Text + "', " +
            //               "Cat_Desc = '" + txtDesc.Text + "', " +
            //               "Cat_Status = '" + txtStatus.Text + "' " +
            //               "WHERE Cat_Id = " + getId;


            //connection.fn_ExeNonQuery(strUp);
            //Display_Grid();


            FileUpload fuImage =
      (FileUpload)gvCategory.Rows[i].FindControl("fuCategoryImage");

            string imagePath = "";

            if (fuImage.HasFile)
            {
                imagePath = "~/CategoryImages/" + fuImage.FileName;

                fuImage.SaveAs(Server.MapPath(imagePath));

                string strUp = "UPDATE CategoryTable SET " +
                               //"Cat_Name = '" + txtName.Text + "', " +
                               "Cat_Desc = '" + txtDesc.Text + "', " +
                               "Cat_Img = '" + imagePath + "', " +
                               "Cat_Status = '" + txtStatus.Text + "' " +
                               "WHERE Cat_Id = " + getId;

                connection.fn_ExeNonQuery(strUp);
            }
            else
            {
                string strUp = "UPDATE CategoryTable SET " +
                               //"Cat_Name = '" + txtName.Text + "', " +
                               "Cat_Desc = '" + txtDesc.Text + "', " +
                               "Cat_Status = '" + txtStatus.Text + "' " +
                               "WHERE Cat_Id = " + getId;

                connection.fn_ExeNonQuery(strUp);
            }
            gvCategory.EditIndex = -1;
            Display_Grid();
        }
    }
}

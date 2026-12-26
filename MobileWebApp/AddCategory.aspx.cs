using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        ConnectionClass connection = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string path = "~/CategoryImages/" + fuCatImage.FileName; //path
            fuCatImage.SaveAs(MapPath(path));

            string str = "insert into CategoryTable values('" + txtCatName.Text + "','" + txtCatDes.Text + "','" + path + "','Available')";

            
            int o = connection.fn_ExeNonQuery(str);
            if (o == 1)
            {
                Response.Redirect("EditCategory.aspx");
            }
        }
    }
}
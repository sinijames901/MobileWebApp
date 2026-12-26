using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class Login : System.Web.UI.Page
    {
        ConnectionClass connection = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string sel = "select count(Reg_Id) from LoginTable where Username='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
            string cid = connection.fn_ExeScalar(sel);

            int cid1 = Convert.ToInt32(cid);

            if (cid1 == 1)
            {
                string str1 = "select Reg_Id from LoginTable  where Username='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
                string regId = connection.fn_ExeScalar(str1);
                Session["regId"] = regId;

                string str2 = "select Log_Type from LoginTable  where Username='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
                string log_type = connection.fn_ExeScalar(str2);

                if (log_type == "Admin")
                {
                    Response.Redirect("AdminHome.aspx");
                }
                else
                {
                    Response.Redirect("UserHome.aspx");
                }
            }
            else
            {
                Label1.Text = "Invalid User Name and Password";
            }
        }
    }
}
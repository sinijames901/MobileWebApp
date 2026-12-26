using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class Register : System.Web.UI.Page
    {
        ConnectionClass connection = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string sel = "select max(Reg_Id) from LoginTable";
            string maxRegId = connection.fn_ExeScalar(sel);

            int reg_id = 0;

            if (maxRegId == "")
            {
                reg_id = 1;
            }
            else
            {
                int newRegId = Convert.ToInt32(maxRegId);
                reg_id = newRegId + 1;
            }

            string ins = "insert into UserTable values (" + reg_id + ",'" + txtUserName.Text + "','" + txtAge.Text + "','" + txtEmail.Text + "','" + txtPhone.Text + "','" + txtAddress.Text + "','Active')";

            int i = connection.fn_ExeNonQuery(ins);
            if (i == 1)
            {
                string inslog = "insert into LoginTable values (" + reg_id + ",'" + TextBox1.Text + "','" + TextBox2.Text + "','User')";
                int j = connection.fn_ExeNonQuery(inslog);
                if (i == 1 && j == 1)
                {
                    Label1.Text = "Successfully Registered ";
                }
                else
                {
                    Label1.Text = "Invalid Entry";
                }
            }

        
        }
    }
}
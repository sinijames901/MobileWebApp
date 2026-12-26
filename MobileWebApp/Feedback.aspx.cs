using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MobileWebApp
{
    public partial class Feedback : System.Web.UI.Page
    {
        ConnectionClass connection = new ConnectionClass();

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["regId"]);

            int prodId = Convert.ToInt32(txtProdId.Text);

            string feedback = txtFeedback.Text;


            string qry = "insert into FieldbackTable " +
                         "(User_Id, Prod_Id, Fieldback_Msg, Replay_Msg, Fieldback_Date, Fieldback_Status) " +
                         "values (" + userId + "," +
                         prodId + ",'" +
                         feedback + "','',GETDATE(),'Active')";

            int i = connection.fn_ExeNonQuery(qry);

            if (i > 0)
            {
                lblMsg.Text = "Feedback inserted successfully!";
            }
            else
            {
                lblMsg.Text = "Feedback insertion failed!";
            }
        }
    }
}
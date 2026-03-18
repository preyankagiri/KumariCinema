using System;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    public partial class SHOW : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void FormView1_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            GridView1.DataBind();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
           
            TextBox txtDate = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtEditShowDate");

            if (txtDate != null)
            {
               
                e.NewValues["SHOW_DATE"] = txtDate.Text.Trim();
            }
        }
    }
}
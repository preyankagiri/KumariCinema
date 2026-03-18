using System;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    public partial class MOVIE : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }

        protected void FormView1_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            GridView1.DataBind();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            
            TextBox txtDate = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtEditDate");

            if (txtDate != null)
            {
             
                e.NewValues["RELEASE_DATE"] = txtDate.Text.Trim();
            }
        }
    }
}
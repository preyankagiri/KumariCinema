using System;
using System.Web.UI.WebControls;
namespace KumariCinema
{
    public partial class THEATER : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e) { }
        protected void FormView1_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            GridView1.DataBind();
        }
    }
}

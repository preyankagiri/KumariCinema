using System;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    public partial class CUSTOMER : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Nothing needed here — SqlDataSource handles data binding automatically
        }

        // Refresh GridView after a new customer is inserted via FormView
        protected void FormView1_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            GridView1.DataBind();
        }
    }
}
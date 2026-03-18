using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace KumariCinema
{
    public partial class UserTicket : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string customerID = ddlCustomer.SelectedValue;

            // Load customer info
            SqlDataSource3.SelectParameters["cid"].DefaultValue = customerID;
            DataView dvCustomer = (DataView)SqlDataSource3.Select(
                DataSourceSelectArguments.Empty);

            if (dvCustomer != null && dvCustomer.Count > 0)
            {
                lblCustomerID.Text = dvCustomer[0]["CUSTOMER_ID"].ToString();
                lblCustomerName.Text = dvCustomer[0]["CUSTOMER_NAME"].ToString();
                lblCustomerAddress.Text = dvCustomer[0]["CUSTOMER_ADDRESS"].ToString();
                lblCustomerEmail.Text = dvCustomer[0]["CUSTOMER_EMAIL"].ToString();
                pnlCustomerInfo.Visible = true;
            }

            // Load tickets
            SqlDataSource4.SelectParameters["customerID"].DefaultValue = customerID;
            DataView dvTickets = (DataView)SqlDataSource4.Select(
                DataSourceSelectArguments.Empty);

            if (dvTickets != null)
            {
                GridView1.DataSource = dvTickets;
                GridView1.DataBind();
                lblTotalTickets.Text = dvTickets.Count.ToString();
            }
            else
            {
                GridView1.DataSource = null;
                GridView1.DataBind();
                lblTotalTickets.Text = "0";
            }

            pnlResults.Visible = true;
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            pnlCustomerInfo.Visible = false;
            pnlResults.Visible = false;
            GridView1.DataSource = null;
            GridView1.DataBind();
        }
    }
}

using System;
using System.Data;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class THEATERCITYHALL : System.Web.UI.Page
    {
        string connStr = System.Web.Configuration.WebConfigurationManager
                         .ConnectionStrings["ConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GridView1.DataBind();
            }
        }

        void LoadAllHalls()
        {
            SqlDataSource1.SelectCommand = "SELECT * FROM HALL";
            GridView1.DataBind();
            lblGridTitle.Text = "All Halls";
            pnlTheaterInfo.Visible = false;
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            string theaterID = ddlTheaterFilter.SelectedValue;
            SqlDataSource1.SelectCommand =
                "SELECT * FROM HALL WHERE THEATER_ID = " + theaterID;
            GridView1.DataBind();
            lblGridTitle.Text = "Halls for — " + ddlTheaterFilter.SelectedItem.Text;
            LoadTheaterInfo(theaterID);
        }

        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            LoadAllHalls();
        }

        protected void ddlTheaterFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            string theaterID = ddlTheaterFilter.SelectedValue;
            SqlDataSource1.SelectCommand =
                "SELECT * FROM HALL WHERE THEATER_ID = " + theaterID;
            GridView1.DataBind();
            lblGridTitle.Text = "Halls for — " + ddlTheaterFilter.SelectedItem.Text;
            LoadTheaterInfo(theaterID);
        }

        void LoadTheaterInfo(string theaterID)
        {
            using (OracleConnection conn = new OracleConnection(connStr))
            {
                string query = "SELECT * FROM THEATER WHERE THEATER_ID = :id";
                OracleCommand cmd = new OracleCommand(query, conn);
                cmd.Parameters.Add(":id", theaterID);
                OracleDataAdapter da = new OracleDataAdapter(cmd);
                DataTable dt = new DataTable();
                conn.Open();
                da.Fill(dt);
                if (dt.Rows.Count > 0)
                {
                    lblTheaterName.Text    = dt.Rows[0]["THEATER_NAME"].ToString();
                    lblTheaterCity.Text    = dt.Rows[0]["THEATER_CITY"].ToString();
                    lblTheaterID.Text      = dt.Rows[0]["THEATER_ID"].ToString();
                    pnlTheaterInfo.Visible = true;
                }
            }
        }

        protected void FormView1_ItemInserted(object sender, FormViewInsertedEventArgs e)
        {
            LoadAllHalls();
        }
    }
}


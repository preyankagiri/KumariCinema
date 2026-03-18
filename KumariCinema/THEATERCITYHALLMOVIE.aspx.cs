using System;
using System.Data;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class TheaterCityHallMovie : System.Web.UI.Page
    {
        string connStr = System.Web.Configuration.WebConfigurationManager
                         .ConnectionStrings["ConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string theaterID = ddlTheater.SelectedValue;

            // Load theater info
            LoadTheaterInfo(theaterID);

            // Load movies and showtimes
            string query = @"
                SELECT
                    H.HALL_NUMBER,
                    H.HALL_CAPACITY,
                    M.MOVIE_TITLE,
                    M.MOVIE_GENRE,
                    M.MOVIE_LANGUAGE,
                    S.SHOW_DATE,
                    S.SHOW_TIME
                FROM THEATER T
                JOIN HALL H ON T.THEATER_ID = H.THEATER_ID
                JOIN SHOW S ON H.HALL_ID    = S.HALL_ID
                JOIN MOVIE M   ON S.MOVIE_ID   = M.MOVIE_ID
                WHERE T.THEATER_ID = :theaterID
                ORDER BY S.SHOW_DATE, S.SHOW_TIME";

            using (OracleConnection conn = new OracleConnection(connStr))
            {
                OracleCommand cmd = new OracleCommand(query, conn);
                cmd.Parameters.Add(":theaterID", theaterID);
                OracleDataAdapter da = new OracleDataAdapter(cmd);
                DataTable dt = new DataTable();
                conn.Open();
                da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
                lblTotalShows.Text = dt.Rows.Count.ToString();
                pnlResults.Visible = true;
            }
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
                    lblTheaterName.Text = dt.Rows[0]["THEATER_NAME"].ToString();
                    lblTheaterCity.Text = dt.Rows[0]["THEATER_CITY"].ToString();
                    pnlTheaterInfo.Visible = true;
                }
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            pnlTheaterInfo.Visible = false;
            pnlResults.Visible = false;
            GridView1.DataSource = null;
            GridView1.DataBind();
        }
    }
}


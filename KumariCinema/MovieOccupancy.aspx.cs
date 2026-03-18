using System;
using System.Data;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class MovieOccupancy : System.Web.UI.Page
    {
        string connStr = System.Web.Configuration.WebConfigurationManager
                         .ConnectionStrings["ConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string movieID = ddlMovie.SelectedValue;
            LoadMovieInfo(movieID);

            string query = @"SELECT * FROM (
                SELECT
                    ROWNUM AS RANK,
                    THEATER_NAME,
                    THEATER_CITY,
                    HALL_NUMBER,
                    HALL_CAPACITY,
                    TICKETS_SOLD,
                    ROUND((TICKETS_SOLD / HALL_CAPACITY) * 100, 2) AS OCCUPANCY_PCT
                FROM (
                    SELECT
                        T.THEATER_NAME,
                        T.THEATER_CITY,
                        H.HALL_NUMBER,
                        H.HALL_CAPACITY,
                        COUNT(TK.TICKET_ID) AS TICKETS_SOLD
                    FROM THEATER T
                    JOIN HALL H ON T.THEATER_ID = H.THEATER_ID
                    JOIN SHOW S ON H.HALL_ID = S.HALL_ID
                    JOIN BOOKING B ON S.SHOW_ID = B.SHOW_ID
                    JOIN TICKET TK ON B.BOOKING_ID = TK.BOOKING_ID
                    WHERE S.MOVIE_ID = :movieID
                    AND TK.PAYMENT_STATUS = 'Paid'
                    GROUP BY
                        T.THEATER_NAME,
                        T.THEATER_CITY,
                        H.HALL_NUMBER,
                        H.HALL_CAPACITY
                    ORDER BY TICKETS_SOLD DESC
                )
                WHERE ROWNUM <= 3
            )";

            using (OracleConnection conn = new OracleConnection(connStr))
            {
                OracleCommand cmd = new OracleCommand(query, conn);
                cmd.Parameters.Add(":movieID", movieID);
                OracleDataAdapter da = new OracleDataAdapter(cmd);
                DataTable dt = new DataTable();
                conn.Open();
                da.Fill(dt);
                GridView1.DataSource = dt;
                GridView1.DataBind();
                pnlResults.Visible = true;
            }
        }

        void LoadMovieInfo(string movieID)
        {
            using (OracleConnection conn = new OracleConnection(connStr))
            {
                string query = "SELECT * FROM MOVIE WHERE MOVIE_ID = :id";
                OracleCommand cmd = new OracleCommand(query, conn);
                cmd.Parameters.Add(":id", movieID);
                OracleDataAdapter da = new OracleDataAdapter(cmd);
                DataTable dt = new DataTable();
                conn.Open();
                da.Fill(dt);

                if (dt.Rows.Count > 0)
                {
                    lblMovieTitle.Text = dt.Rows[0]["MOVIE_TITLE"].ToString();
                    lblMovieGenre.Text = dt.Rows[0]["MOVIE_GENRE"].ToString();
                    lblMovieLanguage.Text = dt.Rows[0]["MOVIE_LANGUAGE"].ToString();
                    lblReleaseDate.Text = Convert.ToDateTime(
                                           dt.Rows[0]["RELEASE_DATE"])
                                           .ToString("dd-MMM-yyyy");
                    pnlMovieInfo.Visible = true;
                }
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            pnlMovieInfo.Visible = false;
            pnlResults.Visible = false;
            GridView1.DataSource = null;
            GridView1.DataBind();
        }
    }
}

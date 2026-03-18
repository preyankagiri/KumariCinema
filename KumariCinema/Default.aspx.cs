using System;
using System.Data;
using Oracle.ManagedDataAccess.Client;

namespace KumariCinema
{
    public partial class Default : System.Web.UI.Page
    {
        string connStr = System.Web.Configuration.WebConfigurationManager
                         .ConnectionStrings["ConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadStats();
            }
        }

        void LoadStats()
        {
            using (OracleConnection conn = new OracleConnection(connStr))
            {
                conn.Open();

                // Customer count
                OracleCommand cmd = new OracleCommand(
                    "SELECT COUNT(*) FROM CUSTOMER", conn);
                lblCustomerCount.Text = cmd.ExecuteScalar().ToString();

                // Movie count
                cmd.CommandText = "SELECT COUNT(*) FROM MOVIE";
                lblMovieCount.Text = cmd.ExecuteScalar().ToString();

                // Theater count
                cmd.CommandText = "SELECT COUNT(*) FROM THEATER";
                lblTheaterCount.Text = cmd.ExecuteScalar().ToString();

                // Show count
                cmd.CommandText = "SELECT COUNT(*) FROM SHOW";
                lblShowCount.Text = cmd.ExecuteScalar().ToString();

                // Booking count
                cmd.CommandText = "SELECT COUNT(*) FROM BOOKING";
                lblBookingCount.Text = cmd.ExecuteScalar().ToString();

                // Ticket count
                cmd.CommandText = "SELECT COUNT(*) FROM TICKET";
                lblTicketCount.Text = cmd.ExecuteScalar().ToString();
            }
        }
    }
}


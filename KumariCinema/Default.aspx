<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="KumariCinema.Default" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Kumari Cinemas - Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet" />
    <style>
        body {
            background: #0d0d14;
            color: #f0f0f5;
            font-family: 'DM Sans', sans-serif;
            margin: 0;
            padding: 0;
        }

        /* ── NAVBAR ── */
        .navbar {
            background: #13131f !important;
            border-bottom: 2px solid #e50914;
            padding: 12px 30px;
        }
        .navbar-brand {
            font-family: 'Bebas Neue', sans-serif;
            font-size: 1.8rem;
            letter-spacing: 3px;
            color: #f5c518 !important;
        }
        .navbar-brand span {
            color: #e50914;
        }
        .nav-link {
            color: #aaaacc !important;
            font-size: 0.85rem;
            font-weight: 500;
            letter-spacing: 1px;
            text-transform: uppercase;
            padding: 6px 14px !important;
            border-radius: 6px;
            transition: all 0.2s;
        }
        .nav-link:hover {
            color: #f0f0f5 !important;
            background: rgba(229,9,20,0.15);
        }
        .nav-link.active {
            color: #f5c518 !important;
            background: rgba(245,197,24,0.1);
        }

        /* ── HERO ── */
        .hero {
            background: linear-gradient(135deg, #0d0d14 0%, #1a0a0a 50%, #0d0d14 100%);
            border-bottom: 1px solid #2a2a3d;
            padding: 60px 40px;
            text-align: center;
        }
        .hero-title {
            font-family: 'Bebas Neue', sans-serif;
            font-size: 4rem;
            letter-spacing: 6px;
            color: #f5c518;
            margin-bottom: 8px;
        }
        .hero-title span {
            color: #e50914;
        }
        .hero-subtitle {
            color: #8888aa;
            font-size: 1rem;
            letter-spacing: 2px;
            text-transform: uppercase;
            margin-bottom: 30px;
        }
        .hero-badge {
            display: inline-block;
            background: rgba(229,9,20,0.15);
            border: 1px solid rgba(229,9,20,0.3);
            color: #f87171;
            font-size: 0.8rem;
            padding: 6px 16px;
            border-radius: 20px;
            letter-spacing: 1px;
        }

        /* ── STATS ROW ── */
        .stats-row {
            padding: 30px 40px;
            background: #13131f;
            border-bottom: 1px solid #2a2a3d;
        }
        .stat-card {
            background: #1e1e2e;
            border: 1px solid #2a2a3d;
            border-top: 3px solid #e50914;
            border-radius: 12px;
            padding: 20px 24px;
            text-align: center;
        }
        .stat-number {
            font-family: 'Bebas Neue', sans-serif;
            font-size: 2.5rem;
            color: #f5c518;
            line-height: 1;
        }
        .stat-label {
            font-size: 0.72rem;
            font-weight: 600;
            letter-spacing: 1.5px;
            text-transform: uppercase;
            color: #8888aa;
            margin-top: 6px;
        }

        /* ── SECTION TITLE ── */
        .section-title {
            font-family: 'Bebas Neue', sans-serif;
            font-size: 1.4rem;
            letter-spacing: 3px;
            color: #f5c518;
            border-left: 4px solid #e50914;
            padding-left: 14px;
            margin-bottom: 20px;
        }

        /* ── MENU CARDS ── */
        .menu-card {
            background: #1e1e2e;
            border: 1px solid #2a2a3d;
            border-radius: 14px;
            padding: 24px;
            text-decoration: none;
            display: block;
            transition: all 0.25s;
            height: 100%;
        }
        .menu-card:hover {
            border-color: #e50914;
            transform: translateY(-4px);
            box-shadow: 0 8px 32px rgba(229,9,20,0.2);
            text-decoration: none;
        }
        .menu-card-icon {
            font-size: 2rem;
            margin-bottom: 14px;
            display: block;
        }
        .menu-card-title {
            font-family: 'Bebas Neue', sans-serif;
            font-size: 1.1rem;
            letter-spacing: 2px;
            color: #f5c518;
            margin-bottom: 8px;
        }
        .menu-card-desc {
            font-size: 0.82rem;
            color: #8888aa;
            line-height: 1.5;
        }
        .menu-card-badge {
            display: inline-block;
            font-size: 0.7rem;
            padding: 3px 10px;
            border-radius: 12px;
            margin-top: 12px;
            font-weight: 600;
            letter-spacing: 0.5px;
        }
        .badge-basic {
            background: rgba(59,130,246,0.15);
            color: #60a5fa;
            border: 1px solid rgba(59,130,246,0.3);
        }
        .badge-complex {
            background: rgba(229,9,20,0.15);
            color: #f87171;
            border: 1px solid rgba(229,9,20,0.3);
        }

        /* ── FOOTER ── */
        .footer {
            background: #13131f;
            border-top: 1px solid #2a2a3d;
            padding: 20px 40px;
            text-align: center;
            color: #8888aa;
            font-size: 0.82rem;
        }
        .footer span {
            color: #e50914;
        }
    </style>
</head>
<body>
<form id="form1" runat="server">

    <!-- ── NAVBAR ── -->
    <nav class="navbar navbar-expand-lg">
        <a class="navbar-brand" href="Default.aspx">
            🎬 KUMARI<span>CINEMAS</span>
        </a>
        <button class="navbar-toggler border-secondary" type="button"
            data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav ms-auto gap-1">
                <li class="nav-item">
                    <a class="nav-link active" href="Default.aspx">Dashboard</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="CUSTOMER.aspx">Customers</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="MOVIE.aspx">Movies</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="THEATERCITYHALL.aspx">Theaters</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="SHOW.aspx">Shows</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="TICKET.aspx">Tickets</a>
                </li>
            </ul>
        </div>
    </nav>

    <!-- ── HERO ── -->
    <div class="hero">
        <div class="hero-title">KUMARI <span>CINEMAS</span></div>
        <div class="hero-subtitle">Cinema Management System — Nepal</div>
        <div class="hero-badge">📍 Pokhara · Kathmandu · Biratnagar · Chitwan · Butwal</div>
    </div>

    <!-- ── STATS ROW ── -->
    <div class="stats-row">
        <div class="container-fluid">
            <div class="row g-3">
                <div class="col-6 col-md-2">
                    <div class="stat-card">
                        <div class="stat-number">
                            <asp:Label ID="lblCustomerCount" runat="server" Text="0" />
                        </div>
                        <div class="stat-label">Customers</div>
                    </div>
                </div>
                <div class="col-6 col-md-2">
                    <div class="stat-card">
                        <div class="stat-number">
                            <asp:Label ID="lblMovieCount" runat="server" Text="0" />
                        </div>
                        <div class="stat-label">Movies</div>
                    </div>
                </div>
                <div class="col-6 col-md-2">
                    <div class="stat-card">
                        <div class="stat-number">
                            <asp:Label ID="lblTheaterCount" runat="server" Text="0" />
                        </div>
                        <div class="stat-label">Theaters</div>
                    </div>
                </div>
                <div class="col-6 col-md-2">
                    <div class="stat-card">
                        <div class="stat-number">
                            <asp:Label ID="lblShowCount" runat="server" Text="0" />
                        </div>
                        <div class="stat-label">Shows</div>
                    </div>
                </div>
                <div class="col-6 col-md-2">
                    <div class="stat-card">
                        <div class="stat-number">
                            <asp:Label ID="lblBookingCount" runat="server" Text="0" />
                        </div>
                        <div class="stat-label">Bookings</div>
                    </div>
                </div>
                <div class="col-6 col-md-2">
                    <div class="stat-card">
                        <div class="stat-number">
                            <asp:Label ID="lblTicketCount" runat="server" Text="0" />
                        </div>
                        <div class="stat-label">Tickets</div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- ── MAIN CONTENT ── -->
    <div class="container-fluid p-4">

        <!-- Basic Forms -->
        <div class="section-title mt-3">Basic Management Forms</div>
        <div class="row g-3 mb-5">
            <div class="col-6 col-md-4 col-lg-2">
                <a href="CUSTOMER.aspx" class="menu-card">
                    <span class="menu-card-icon">👤</span>
                    <div class="menu-card-title">Customers</div>
                    <div class="menu-card-desc">Add, edit and delete customer records</div>
                    <span class="menu-card-badge badge-basic">Basic Form</span>
                </a>
            </div>
            <div class="col-6 col-md-4 col-lg-2">
                <a href="MOVIE.aspx" class="menu-card">
                    <span class="menu-card-icon">🎬</span>
                    <div class="menu-card-title">Movies</div>
                    <div class="menu-card-desc">Manage movie listings and details</div>
                    <span class="menu-card-badge badge-basic">Basic Form</span>
                </a>
            </div>
            <div class="col-6 col-md-4 col-lg-2">
                <a href="THEATERCITYHALL.aspx" class="menu-card">
                    <span class="menu-card-icon">🏛️</span>
                    <div class="menu-card-title">Theater Halls</div>
                    <div class="menu-card-desc">Manage theaters and their halls</div>
                    <span class="menu-card-badge badge-basic">Basic Form</span>
                </a>
            </div>
            <div class="col-6 col-md-4 col-lg-2">
                <a href="SHOW.aspx" class="menu-card">
                    <span class="menu-card-icon">🕐</span>
                    <div class="menu-card-title">Showtimes</div>
                    <div class="menu-card-desc">Manage show schedules and timings</div>
                    <span class="menu-card-badge badge-basic">Basic Form</span>
                </a>
            </div>
            <div class="col-6 col-md-4 col-lg-2">
                <a href="TICKET.aspx" class="menu-card">
                    <span class="menu-card-icon">🎟️</span>
                    <div class="menu-card-title">Tickets</div>
                    <div class="menu-card-desc">Manage ticket records and payments</div>
                    <span class="menu-card-badge badge-basic">Basic Form</span>
                </a>
            </div>
        </div>

        <!-- Complex Forms -->
        <div class="section-title">Complex Report Forms</div>
        <div class="row g-3 mb-5">
            <div class="col-12 col-md-4">
                <a href="UserTicket.aspx" class="menu-card">
                    <span class="menu-card-icon">🎫</span>
                    <div class="menu-card-title">User Ticket Report</div>
                    <div class="menu-card-desc">
                        View all tickets purchased by a customer
                        in the last 6 months including booking
                        details and payment status
                    </div>
                    <span class="menu-card-badge badge-complex">Complex Form</span>
                </a>
            </div>
            <div class="col-12 col-md-4">
                <a href="THEATERCITYHALLMOVIE.aspx" class="menu-card">
                    <span class="menu-card-icon">🎭</span>
                    <div class="menu-card-title">Theater Movie Report</div>
                    <div class="menu-card-desc">
                        View all movies and showtimes for any
                        selected theater across all its halls
                        and screening schedules
                    </div>
                    <span class="menu-card-badge badge-complex">Complex Form</span>
                </a>
            </div>
            <div class="col-12 col-md-4">
                <a href="MovieOccupancy.aspx" class="menu-card">
                    <span class="menu-card-icon">📊</span>
                    <div class="menu-card-title">Occupancy Performer</div>
                    <div class="menu-card-desc">
                        Find top 3 theaters with highest seat
                        occupancy percentage for any movie
                        based on paid tickets only
                    </div>
                    <span class="menu-card-badge badge-complex">Complex Form</span>
                </a>
            </div>
        </div>

    </div>

    <!-- ── FOOTER ── -->
    <div class="footer">
        KumariCinemas Management System &nbsp;|&nbsp;
        CC6012NI Data and Web Development &nbsp;|&nbsp;
        Islington College &nbsp;<span>♥</span>&nbsp; London Met
    </div>

</form>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


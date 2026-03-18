<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MovieOccupancy.aspx.cs" Inherits="KumariCinema.MovieOccupancy" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Kumari Cinemas - Movie Occupancy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        .card-header {
            background: #16162a !important;
        }
        .card-header h5 {
            color: #f5c518 !important;
        }
        .form-label {
            color: #aaaacc !important;
        }
        .text-light.fw-bold {
            color: #f0f0f5 !important;
        }
        .text-muted.small.text-uppercase {
            color: #aaaacc !important;
        }
    </style>
</head>
<body class="bg-dark text-light p-4">
<form id="form1" runat="server">

    <h2 class="text-warning border-start border-danger border-4 ps-3 mb-4">
        Movie Theater Occupancy Performer
    </h2>

    <!-- FILTER -->
    <div class="card bg-secondary bg-opacity-25 border-danger mb-4">
        <div class="card-header border-danger">
            <h5 class="text-warning mb-0">Select Movie</h5>
        </div>
        <div class="card-body">
            <div class="row g-3 align-items-end">
                <div class="col-md-6">
                    <label class="form-label text-muted small text-uppercase">
                        Movie
                    </label>
                    <asp:DropDownList ID="ddlMovie" runat="server"
                        DataSourceID="SqlDataSource2"
                        DataTextField="MOVIE_TITLE"
                        DataValueField="MOVIE_ID"
                        CssClass="form-select bg-dark text-light border-secondary">
                    </asp:DropDownList>
                </div>
                <div class="col-md-2">
                    <asp:Button ID="btnSearch" runat="server"
                        Text="Search"
                        CssClass="btn btn-danger w-100"
                        OnClick="btnSearch_Click" />
                </div>
                <div class="col-md-2">
                    <asp:Button ID="btnClear" runat="server"
                        Text="Clear"
                        CssClass="btn btn-outline-secondary w-100"
                        OnClick="btnClear_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- MOVIE INFO CARD -->
    <asp:Panel ID="pnlMovieInfo" runat="server" Visible="false">
        <div class="card bg-secondary bg-opacity-25 border-warning mb-4">
            <div class="card-header border-warning">
                <h5 class="text-warning mb-0">Movie Information</h5>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-3">
                        <p class="text-muted small text-uppercase mb-1">Movie Title</p>
                        <asp:Label ID="lblMovieTitle" runat="server"
                            CssClass="text-light fw-bold fs-5" />
                    </div>
                    <div class="col-md-3">
                        <p class="text-muted small text-uppercase mb-1">Genre</p>
                        <asp:Label ID="lblMovieGenre" runat="server"
                            CssClass="text-light fw-bold fs-5" />
                    </div>
                    <div class="col-md-3">
                        <p class="text-muted small text-uppercase mb-1">Language</p>
                        <asp:Label ID="lblMovieLanguage" runat="server"
                            CssClass="text-light fw-bold fs-5" />
                    </div>
                    <div class="col-md-3">
                        <p class="text-muted small text-uppercase mb-1">Release Date</p>
                        <asp:Label ID="lblReleaseDate" runat="server"
                            CssClass="text-light fw-bold fs-5" />
                    </div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- RESULTS -->
    <asp:Panel ID="pnlResults" runat="server" Visible="false">
        <h5 class="text-warning mb-3">
            Top 3 Theaters by Seat Occupancy
            <span class="text-muted small">(Paid tickets only)</span>
        </h5>
        <div class="table-responsive">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                CssClass="table table-dark table-striped table-hover table-bordered"
                BorderWidth="0" GridLines="None">
                <HeaderStyle CssClass="table-warning text-dark" />
                <EmptyDataTemplate>
                    <p class="text-center text-muted p-3">
                        No occupancy data found for this movie.
                    </p>
                </EmptyDataTemplate>
                <Columns>
                    <asp:BoundField DataField="RANK"
                        HeaderText="Rank" />
                    <asp:BoundField DataField="THEATER_NAME"
                        HeaderText="Theater" />
                    <asp:BoundField DataField="THEATER_CITY"
                        HeaderText="City" />
                    <asp:BoundField DataField="HALL_NUMBER"
                        HeaderText="Hall" />
                    <asp:BoundField DataField="HALL_CAPACITY"
                        HeaderText="Capacity" />
                    <asp:BoundField DataField="TICKETS_SOLD"
                        HeaderText="Tickets Sold" />
                    <asp:BoundField DataField="OCCUPANCY_PCT"
                        HeaderText="Occupancy %"
                        DataFormatString="{0:N2}" />
                </Columns>
            </asp:GridView>
        </div>
    </asp:Panel>

    <!-- Movie dropdown data source -->
    <asp:SqlDataSource ID="SqlDataSource2" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT MOVIE_ID, MOVIE_TITLE FROM MOVIE ORDER BY MOVIE_TITLE">
    </asp:SqlDataSource>

</form>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

     
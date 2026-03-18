<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TheaterCityHallMovie.aspx.cs" Inherits="KumariCinema.TheaterCityHallMovie" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Kumari Cinemas - Theater Movie Report</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
    .card-header {
        background: #16162a !important;
    }
    .card-header h5 {
        color: #f5c518 !important;
    }
    .card-header.border-warning h5 {
        color: #f5c518 !important;
    }
    .card-header.border-danger h5 {
        color: #f5c518 !important;
    }
    /* ADD THESE TWO: */
    .form-label {
        color: #aaaacc !important;
    }
    p.text-muted {
        color: #aaaacc !important;
    }
</style>
</head>
<body class="bg-dark text-light p-4">
<form id="form1" runat="server">

    <h2 class="text-warning border-start border-danger border-4 ps-3 mb-4">
        Theater City Hall Movie Report
    </h2>

    <!-- FILTER -->
    <div class="card bg-secondary bg-opacity-25 border-danger mb-4">
        <div class="card-header border-danger">
            <h5 class="text-warning mb-0">Select Theater</h5>
        </div>
        <div class="card-body">
            <div class="row g-3 align-items-end">
                <div class="col-md-6">
                    <label class="form-label text-muted small text-uppercase">
                        Theater
                    </label>
                    <asp:DropDownList ID="ddlTheater" runat="server"
                        DataSourceID="SqlDataSource2"
                        DataTextField="DISPLAY_NAME"
                        DataValueField="THEATER_ID"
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

    <!-- THEATER INFO CARD -->
    <asp:Panel ID="pnlTheaterInfo" runat="server" Visible="false">
        <div class="card bg-secondary bg-opacity-25 border-warning mb-4">
            <div class="card-header border-warning">
                <h5 class="text-warning mb-0">Theater Information</h5>
            </div>
            <div class="card-body">
                <div class="row">
                    <div class="col-md-4">
                        <p class="text-muted small text-uppercase mb-1">Theater Name</p>
                        <asp:Label ID="lblTheaterName" runat="server"
                            CssClass="text-light fw-bold fs-5" />
                    </div>
                    <div class="col-md-4">
                        <p class="text-muted small text-uppercase mb-1">City</p>
                        <asp:Label ID="lblTheaterCity" runat="server"
                            CssClass="text-light fw-bold fs-5" />
                    </div>
                    <div class="col-md-4">
                        <p class="text-muted small text-uppercase mb-1">Total Shows Found</p>
                        <asp:Label ID="lblTotalShows" runat="server"
                            CssClass="text-warning fw-bold fs-5" />
                    </div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- RESULTS -->
    <asp:Panel ID="pnlResults" runat="server" Visible="false">
        <h5 class="text-warning mb-3">Movies and Showtimes</h5>
        <div class="table-responsive">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                CssClass="table table-dark table-striped table-hover table-bordered"
                BorderWidth="0" GridLines="None">
                <HeaderStyle CssClass="table-warning text-dark" />
                <EmptyDataTemplate>
                    <p class="text-center text-muted p-3">
                        No movies found for this theater.
                    </p>
                </EmptyDataTemplate>
                <Columns>
                    <asp:BoundField DataField="HALL_NUMBER"
                        HeaderText="Hall" />
                    <asp:BoundField DataField="HALL_CAPACITY"
                        HeaderText="Capacity" />
                    <asp:BoundField DataField="MOVIE_TITLE"
                        HeaderText="Movie" />
                    <asp:BoundField DataField="MOVIE_GENRE"
                        HeaderText="Genre" />
                    <asp:BoundField DataField="MOVIE_LANGUAGE"
                        HeaderText="Language" />
                    <asp:BoundField DataField="SHOW_DATE"
                        HeaderText="Show Date"
                        DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:BoundField DataField="SHOW_TIME"
                        HeaderText="Show Time" />
                </Columns>
            </asp:GridView>
        </div>
    </asp:Panel>

    <!-- Theater dropdown data source -->
    <asp:SqlDataSource ID="SqlDataSource2" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT THEATER_ID, THEATER_NAME || ' - ' || THEATER_CITY AS DISPLAY_NAME FROM THEATER ORDER BY THEATER_NAME">
    </asp:SqlDataSource>

</form>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

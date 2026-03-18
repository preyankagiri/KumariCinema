<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserTicket.aspx.cs" Inherits="KumariCinema.UserTicket" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Kumari Cinemas - User Ticket</title>
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background:#0d0d14; color:#f0f0f5; font-family:'DM Sans',sans-serif; padding:30px; }
        .page-title { font-family:'Bebas Neue',sans-serif; font-size:2rem; letter-spacing:3px;
            color:#f5c518; border-left:5px solid #e50914; padding-left:14px; margin-bottom:28px; }
        .cinema-card { background:#1e1e2e; border:1px solid #3a3a55; border-top:4px solid #e50914;
            border-radius:14px; padding:24px 28px; margin-bottom:28px; box-shadow:0 6px 30px rgba(0,0,0,0.5); }
        .cinema-card-title { font-family:'Bebas Neue',sans-serif; font-size:1.2rem;
            letter-spacing:2px; color:#f5c518; margin-bottom:18px; }
        .info-card { background:#1e1e2e; border:1px solid #3a3a55; border-top:4px solid #f5c518;
            border-radius:14px; padding:20px 28px; margin-bottom:28px; }
        .info-label { font-size:0.72rem; font-weight:600; letter-spacing:1.5px;
            text-transform:uppercase; color:#8888aa; margin-bottom:4px; }
        .info-value { font-size:1.05rem; font-weight:600; color:#f0f0f5; }
        .section-heading { font-family:'Bebas Neue',sans-serif; font-size:1.3rem; letter-spacing:2px;
            color:#f5c518; border-left:4px solid #e50914; padding-left:12px; margin-bottom:14px; }
        .form-label { font-size:0.72rem !important; font-weight:600 !important; letter-spacing:1.5px !important;
            text-transform:uppercase !important; color:#aaaacc !important; margin-bottom:6px !important; }
        .form-control, .form-select {
            background:#13131f !important; border:1.5px solid #4a4a6a !important;
            color:#f0f0f5 !important; border-radius:8px !important; padding:10px 14px !important;
            font-family:'DM Sans',sans-serif !important; font-size:0.93rem !important; }
        .form-control:focus, .form-select:focus {
            border-color:#e50914 !important; box-shadow:0 0 0 3px rgba(229,9,20,0.2) !important; outline:none !important; }
        .form-select option { background:#1e1e2e; color:#f0f0f5; }
        .btn-cinema { background:linear-gradient(135deg,#e50914,#b00710); color:#fff; border:none;
            border-radius:8px; padding:10px 22px; font-family:'DM Sans',sans-serif; font-weight:600;
            font-size:0.9rem; box-shadow:0 4px 14px rgba(229,9,20,0.4); transition:all 0.2s; cursor:pointer; }
        .btn-cinema:hover { transform:translateY(-2px); color:#fff; }
        .btn-outline-cinema { background:transparent; color:#8888aa; border:1.5px solid #3a3a55;
            border-radius:8px; padding:10px 18px; font-family:'DM Sans',sans-serif; font-weight:500;
            font-size:0.9rem; transition:all 0.2s; cursor:pointer; }
        .btn-outline-cinema:hover { color:#f0f0f5; border-color:#8888aa; }
        .total-badge { background:rgba(245,197,24,0.1); border:1px solid rgba(245,197,24,0.3);
            border-radius:10px; padding:12px 20px; margin-bottom:20px; display:inline-block; }
        .table-dark { background:#1e1e2e !important; }
        .table-dark td, .table-dark th { border-color:#2a2a3d !important; vertical-align:middle; }
        .table-dark tbody tr:hover td { background:rgba(229,9,20,0.07) !important; }
        .table-warning th { color:#1a1a1a !important; font-family:'Bebas Neue',sans-serif; letter-spacing:1.5px; font-size:0.95rem; }
    </style>
</head>
<body>
<form id="form1" runat="server">

    <div class="page-title">🎟️ User Ticket Report</div>

    <!-- ── FILTER ── -->
    <div class="cinema-card">
        <div class="cinema-card-title">🔍 Search by Customer</div>
        <div class="row g-3 align-items-end">
            <div class="col-md-6">
                <label class="form-label">Select Customer</label>
                <asp:DropDownList ID="ddlCustomer" runat="server"
                    DataSourceID="SqlDataSource2"
                    DataTextField="DISPLAY_NAME"
                    DataValueField="CUSTOMER_ID"
                    CssClass="form-select">
                </asp:DropDownList>
            </div>
            <div class="col-md-2">
                <asp:Button ID="btnSearch" runat="server"
                    Text="Search" CssClass="btn-cinema w-100"
                    OnClick="btnSearch_Click" />
            </div>
            <div class="col-md-2">
                <asp:Button ID="btnClear" runat="server"
                    Text="Clear" CssClass="btn-outline-cinema w-100"
                    OnClick="btnClear_Click" />
            </div>
        </div>
    </div>

    <!-- ── CUSTOMER INFO ── -->
    <asp:Panel ID="pnlCustomerInfo" runat="server" Visible="false">
        <div class="info-card">
            <div class="row">
                <div class="col-md-3">
                    <div class="info-label">Customer ID</div>
                    <div class="info-value"><asp:Label ID="lblCustomerID"      runat="server" /></div>
                </div>
                <div class="col-md-3">
                    <div class="info-label">Name</div>
                    <div class="info-value"><asp:Label ID="lblCustomerName"    runat="server" /></div>
                </div>
                <div class="col-md-3">
                    <div class="info-label">Address</div>
                    <div class="info-value"><asp:Label ID="lblCustomerAddress" runat="server" /></div>
                </div>
                <div class="col-md-3">
                    <div class="info-label">Email</div>
                    <div class="info-value"><asp:Label ID="lblCustomerEmail"   runat="server" /></div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- ── TICKET RESULTS ── -->
    <asp:Panel ID="pnlResults" runat="server" Visible="false">
        <div class="section-heading">Tickets Purchased — Last 6 Months</div>
        <div class="total-badge">
            <span style="color:#8888aa; font-size:0.85rem;">TOTAL TICKETS: </span>
            <asp:Label ID="lblTotalTickets" runat="server"
                style="color:#f5c518; font-weight:700; font-size:1.1rem;" />
        </div>
        <div class="table-responsive">
            <asp:GridView ID="GridView1" runat="server"
                AutoGenerateColumns="False"
                CssClass="table table-dark table-striped table-hover table-bordered"
                BorderWidth="0" GridLines="None">
                <HeaderStyle CssClass="table-warning text-dark" />
                <EmptyDataTemplate>
                    <p class="text-center p-3" style="color:#8888aa;">
                        No tickets found for this customer in the last 6 months.
                    </p>
                </EmptyDataTemplate>
                <Columns>
                    <asp:BoundField DataField="BOOKING_ID"     HeaderText="Booking ID" />
                    <asp:BoundField DataField="BOOKING_DATE"   HeaderText="Booking Date"
                        DataFormatString="{0:dd-MMM-yyyy}" />
                    <asp:BoundField DataField="BOOKING_STATUS" HeaderText="Status" />
                    <asp:BoundField DataField="TICKET_ID"      HeaderText="Ticket ID" />
                    <asp:BoundField DataField="SEAT_NUMBER"    HeaderText="Seat No" />
                    <asp:BoundField DataField="TICKET_PRICE"   HeaderText="Price (Rs)"
                        DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="PAYMENT_STATUS" HeaderText="Payment" />
                </Columns>
            </asp:GridView>
        </div>
    </asp:Panel>

    <!-- Customer dropdown source -->
    <asp:SqlDataSource ID="SqlDataSource2" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT CUSTOMER_ID, CUSTOMER_NAME || ' (ID: ' || CUSTOMER_ID || ')' AS DISPLAY_NAME FROM CUSTOMER ORDER BY CUSTOMER_NAME">
    </asp:SqlDataSource>

    <!-- Customer info source — parameter set in code-behind -->
    <asp:SqlDataSource ID="SqlDataSource3" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT * FROM CUSTOMER WHERE CUSTOMER_ID = :cid">
        <SelectParameters>
            <asp:Parameter Name="cid" DefaultValue="0" />
        </SelectParameters>
    </asp:SqlDataSource>

    <!-- Ticket query source — parameter set in code-behind -->
    <asp:SqlDataSource ID="SqlDataSource4" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT B.BOOKING_ID, B.BOOKING_DATE, B.BOOKING_STATUS, T.TICKET_ID, T.SEAT_NUMBER, T.TICKET_PRICE, T.PAYMENT_STATUS FROM CUSTOMER C JOIN BOOKING B ON C.CUSTOMER_ID = B.CUSTOMER_ID JOIN TICKET T ON B.BOOKING_ID = T.BOOKING_ID WHERE C.CUSTOMER_ID = :customerID AND B.BOOKING_DATE >= ADD_MONTHS(SYSDATE, -6) ORDER BY B.BOOKING_DATE DESC">

        <SelectParameters>
            <asp:Parameter Name="customerID" DefaultValue="0" />
        </SelectParameters>
    </asp:SqlDataSource>

</form>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

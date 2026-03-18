<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="THEATERCITYHALL.aspx.cs" Inherits="KumariCinema.THEATERCITYHALL" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Kumari Cinemas - Theater City Hall</title>
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background:#0d0d14; color:#f0f0f5; font-family:'DM Sans',sans-serif; padding:30px; }
        .page-title { font-family:'Bebas Neue',sans-serif; font-size:2rem; letter-spacing:3px;
            color:#f5c518; border-left:5px solid #e50914; padding-left:14px; margin-bottom:28px; }
        .section-heading { font-family:'Bebas Neue',sans-serif; font-size:1.3rem; letter-spacing:2px;
            color:#f5c518; border-left:4px solid #e50914; padding-left:12px; margin-bottom:14px; }
        .cinema-card { background:#1e1e2e; border:1px solid #3a3a55; border-top:4px solid #e50914;
            border-radius:14px; padding:24px 28px; margin-bottom:28px; box-shadow:0 6px 30px rgba(0,0,0,0.5); }
        .cinema-card-title { font-family:'Bebas Neue',sans-serif; font-size:1.2rem;
            letter-spacing:2px; color:#f5c518; margin-bottom:18px; }
        .info-card { background:#1e1e2e; border:1px solid #3a3a55; border-top:4px solid #f5c518;
            border-radius:14px; padding:20px 28px; margin-bottom:28px; }
        .info-label { font-size:0.72rem; font-weight:600; letter-spacing:1.5px;
            text-transform:uppercase; color:#8888aa; margin-bottom:4px; }
        .info-value { font-size:1.1rem; font-weight:600; color:#f0f0f5; }
        .form-label { font-size:0.72rem !important; font-weight:600 !important; letter-spacing:1.5px !important;
            text-transform:uppercase !important; color:#aaaacc !important; margin-bottom:6px !important; }
        .form-control, .form-select {
            background:#13131f !important; border:1.5px solid #4a4a6a !important;
            color:#f0f0f5 !important; border-radius:8px !important; padding:10px 14px !important;
            font-family:'DM Sans',sans-serif !important; font-size:0.93rem !important; }
        .form-control::placeholder { color:#666688 !important; }
        .form-control:focus, .form-select:focus {
            border-color:#e50914 !important; box-shadow:0 0 0 3px rgba(229,9,20,0.2) !important; outline:none !important; }
        .form-select option { background:#1e1e2e; color:#f0f0f5; }
        .btn-cinema { background:linear-gradient(135deg,#e50914,#b00710); color:#fff; border:none;
            border-radius:8px; padding:10px 22px; font-family:'DM Sans',sans-serif; font-weight:600;
            font-size:0.9rem; box-shadow:0 4px 14px rgba(229,9,20,0.4); transition:all 0.2s;
            white-space:nowrap; cursor:pointer; text-decoration:none; display:inline-block; }
        .btn-cinema:hover { transform:translateY(-2px); color:#fff; }
        .btn-outline-cinema { background:transparent; color:#8888aa; border:1.5px solid #3a3a55;
            border-radius:8px; padding:10px 18px; font-family:'DM Sans',sans-serif; font-weight:500;
            font-size:0.9rem; transition:all 0.2s; white-space:nowrap; cursor:pointer;
            text-decoration:none; display:inline-block; }
        .btn-outline-cinema:hover { color:#f0f0f5; border-color:#8888aa; }
        .table-dark { background:#1e1e2e !important; }
        .table-dark td, .table-dark th { border-color:#2a2a3d !important; vertical-align:middle; }
        .table-dark tbody tr:hover td { background:rgba(229,9,20,0.07) !important; }
        .table-warning th { color:#1a1a1a !important; font-family:'Bebas Neue',sans-serif; letter-spacing:1.5px; font-size:0.95rem; }
        .table td a { font-size:0.82rem; font-weight:600; padding:4px 11px; border-radius:5px; text-decoration:none; margin-right:4px; }
        .table td a:first-child { background:rgba(59,130,246,0.15); color:#60a5fa; border:1px solid rgba(59,130,246,0.3); }
        .table td a:last-child  { background:rgba(239,68,68,0.12); color:#f87171; border:1px solid rgba(239,68,68,0.25); }
        .table td input[type="text"] { background:#13131f; border:1px solid #4a4a6a; color:#f0f0f5; padding:6px 10px; border-radius:6px; font-size:0.88rem; width:100px; }
        .table td select { background:#13131f; border:1px solid #4a4a6a; color:#f0f0f5; padding:6px 10px; border-radius:6px; font-size:0.88rem; }
    </style>
</head>
<body>
<form id="form1" runat="server">

    <div class="page-title">Theater City Hall Details</div>

    <!-- ========== FILTER SECTION ========== -->
    <div class="cinema-card">
        <div class="cinema-card-title">🔍 Filter by Theater</div>
        <div class="row g-3 align-items-end">
            <div class="col-md-6">
                <label class="form-label">Select Theater</label>
                <asp:DropDownList ID="ddlTheaterFilter" runat="server"
                    DataSourceID="SqlDataSource3"
                    DataTextField="DISPLAY_NAME"
                    DataValueField="THEATER_ID"
                    CssClass="form-select">
                </asp:DropDownList>
            </div>
            <div class="col-md-2">
                <asp:Button ID="btnFilter" runat="server"
                    Text="Show Halls"
                    CssClass="btn-cinema w-100"
                    OnClick="btnFilter_Click" />
            </div>
            <div class="col-md-2">
                <asp:Button ID="btnShowAll" runat="server"
                    Text="Show All"
                    CssClass="btn-outline-cinema w-100"
                    OnClick="btnShowAll_Click" />
            </div>
        </div>
    </div>

    <!-- ========== THEATER INFO CARD ========== -->
    <asp:Panel ID="pnlTheaterInfo" runat="server" Visible="false">
        <div class="info-card">
            <div class="row">
                <div class="col-md-4">
                    <div class="info-label">Theater Name</div>
                    <div class="info-value"><asp:Label ID="lblTheaterName" runat="server" /></div>
                </div>
                <div class="col-md-4">
                    <div class="info-label">City</div>
                    <div class="info-value"><asp:Label ID="lblTheaterCity" runat="server" /></div>
                </div>
                <div class="col-md-4">
                    <div class="info-label">Theater ID</div>
                    <div class="info-value"><asp:Label ID="lblTheaterID" runat="server" /></div>
                </div>
            </div>
        </div>
    </asp:Panel>

    <!-- ========== ADD HALL FORM ========== -->
    <div class="cinema-card">
        <div class="cinema-card-title">➕ Add New Hall</div>
        <asp:FormView ID="FormView1" runat="server"
            DataKeyNames="HALL_ID"
            DataSourceID="SqlDataSource1"
            DefaultMode="Insert"
            OnItemInserted="FormView1_ItemInserted">
            <InsertItemTemplate>
                <div class="row g-3 align-items-end">
                    <div class="col-md-2 col-sm-6">
                        <label class="form-label">Hall ID</label>
                        <asp:TextBox ID="HALL_IDTextBox" runat="server"
                            Text='<%# Bind("HALL_ID") %>' CssClass="form-control" placeholder="e.g. 1" />
                    </div>
                    <div class="col-md-2 col-sm-6">
                        <label class="form-label">Hall Number</label>
                        <asp:TextBox ID="HALL_NUMBERTextBox" runat="server"
                            Text='<%# Bind("HALL_NUMBER") %>' CssClass="form-control" placeholder="e.g. H1" />
                    </div>
                    <div class="col-md-2 col-sm-6">
                        <label class="form-label">Capacity</label>
                        <asp:TextBox ID="HALL_CAPACITYTextBox" runat="server"
                            Text='<%# Bind("HALL_CAPACITY") %>' CssClass="form-control" placeholder="e.g. 326" />
                    </div>
                    <div class="col-md-3 col-sm-6">
                        <label class="form-label">Theater</label>
                        <asp:DropDownList ID="THEATER_IDDropDown" runat="server"
                            SelectedValue='<%# Bind("THEATER_ID") %>'
                            DataSourceID="SqlDataSource3"
                            DataTextField="DISPLAY_NAME"
                            DataValueField="THEATER_ID"
                            CssClass="form-select">
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3 col-sm-12 d-flex gap-2">
                        <asp:LinkButton ID="InsertButton" runat="server"
                            CausesValidation="True" CommandName="Insert"
                            Text="Add Hall" CssClass="btn-cinema" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server"
                            CausesValidation="False" CommandName="Cancel"
                            Text="Cancel" CssClass="btn-outline-cinema" />
                    </div>
                </div>
            </InsertItemTemplate>
        </asp:FormView>
    </div>

    <!-- ========== HALL GRIDVIEW ========== -->
    <div class="section-heading">
        <asp:Label ID="lblGridTitle" runat="server" Text="All Halls" />
    </div>
    <div class="table-responsive mb-5">
        <asp:GridView ID="GridView1" runat="server"
            AutoGenerateColumns="False"
            DataKeyNames="HALL_ID"
            DataSourceID="SqlDataSource1"
            CssClass="table table-dark table-striped table-hover table-bordered"
            BorderWidth="0" GridLines="None">
            <HeaderStyle CssClass="table-warning text-dark" />
            <EmptyDataTemplate>
                <p class="text-center p-3" style="color:#8888aa;">No halls found.</p>
            </EmptyDataTemplate>
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True"
                    EditText="Edit" DeleteText="Delete" UpdateText="Save" CancelText="Cancel"
                    ButtonType="Link" />
                <asp:BoundField DataField="HALL_ID"       HeaderText="Hall ID"     ReadOnly="True" />
                <asp:BoundField DataField="HALL_NUMBER"   HeaderText="Hall Number" />
                <asp:BoundField DataField="HALL_CAPACITY" HeaderText="Capacity" />
                <asp:TemplateField HeaderText="Theater">
                    <ItemTemplate>
                        <asp:Label ID="lblTheater" runat="server" Text='<%# Eval("THEATER_ID") %>' />
                    </ItemTemplate>
                    <EditItemTemplate>
                        <asp:DropDownList ID="ddlTheaterEdit" runat="server"
                            SelectedValue='<%# Bind("THEATER_ID") %>'
                            DataSourceID="SqlDataSource3"
                            DataTextField="DISPLAY_NAME"
                            DataValueField="THEATER_ID"
                            CssClass="form-select">
                        </asp:DropDownList>
                    </EditItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

    <!-- Hall SqlDataSource -->
    <asp:SqlDataSource ID="SqlDataSource1" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT * FROM HALL"
        InsertCommand="INSERT INTO HALL VALUES (:HALL_ID,:HALL_NUMBER,:HALL_CAPACITY,:THEATER_ID)"
        UpdateCommand="UPDATE HALL SET HALL_NUMBER=:HALL_NUMBER, HALL_CAPACITY=:HALL_CAPACITY, THEATER_ID=:THEATER_ID WHERE HALL_ID=:HALL_ID"
        DeleteCommand="DELETE FROM HALL WHERE HALL_ID=:HALL_ID">
        <InsertParameters>
            <asp:Parameter Name="HALL_ID" />
            <asp:Parameter Name="HALL_NUMBER" />
            <asp:Parameter Name="HALL_CAPACITY" />
            <asp:Parameter Name="THEATER_ID" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="HALL_NUMBER" />
            <asp:Parameter Name="HALL_CAPACITY" />
            <asp:Parameter Name="THEATER_ID" />
            <asp:Parameter Name="HALL_ID" />
        </UpdateParameters>
        <DeleteParameters>
            <asp:Parameter Name="HALL_ID" />
        </DeleteParameters>
    </asp:SqlDataSource>

    <!-- Theater info SqlDataSource — used by code-behind to load theater details -->
    <asp:SqlDataSource ID="SqlDataSource4" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT * FROM THEATER WHERE THEATER_ID = :tid">
        <SelectParameters>
            <asp:Parameter Name="tid" DefaultValue="0" />
        </SelectParameters>
    </asp:SqlDataSource>

    <!-- Theater dropdown SqlDataSource -->
    <asp:SqlDataSource ID="SqlDataSource3" runat="server"
        ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
        SelectCommand="SELECT THEATER_ID, THEATER_NAME || ' - ' || THEATER_CITY AS DISPLAY_NAME FROM THEATER ORDER BY THEATER_NAME">
    </asp:SqlDataSource>

</form>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="THEATER.aspx.cs" Inherits="KumariCinema.THEATER" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Kumari Cinemas - Theaters</title>
    <link href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        body { background:#0d0d14; color:#f0f0f5; font-family:'DM Sans',sans-serif; margin:0; padding:30px; }
        h2 { font-family:'Bebas Neue',sans-serif; font-size:1.6rem; letter-spacing:3px; color:#f5c518; margin:30px 0 12px 0; border-left:4px solid #e50914; padding-left:12px; }
        #GridView1 { width:100%; border-collapse:collapse; background:#1c1c27; border-radius:12px; overflow:hidden; box-shadow:0 8px 32px rgba(0,0,0,0.5); border:1px solid #2a2a3d; }
        #GridView1 th { background:linear-gradient(135deg,#1a0a0a,#1c1c27); color:#f5c518; font-family:'Bebas Neue',sans-serif; font-size:1rem; letter-spacing:2px; padding:14px 20px; text-align:left; border-bottom:2px solid #e50914; }
        #GridView1 td { padding:12px 20px; border-bottom:1px solid #2a2a3d; color:#f0f0f5; font-size:0.92rem; vertical-align:middle; }
        #GridView1 tr:last-child td { border-bottom:none; }
        #GridView1 tr:hover td { background:rgba(229,9,20,0.06); }
        #GridView1 td a { display:inline-block; padding:5px 13px; border-radius:6px; font-size:0.8rem; font-weight:600; text-decoration:none; margin-right:5px; }
        #GridView1 td a:first-child { background:rgba(59,130,246,0.15); color:#60a5fa; border:1px solid rgba(59,130,246,0.3); }
        #GridView1 td a:last-child { background:rgba(239,68,68,0.12); color:#f87171; border:1px solid rgba(239,68,68,0.25); }
        #GridView1 td input[type="text"] { background:#13131a; border:1px solid #3a3a55; color:#f0f0f5; padding:7px 10px; border-radius:6px; font-size:0.88rem; width:130px; outline:none; }
        #FormView1 { background:#1c1c27; border:1px solid #2a2a3d; border-top:3px solid #e50914; border-radius:12px; padding:28px 32px; box-shadow:0 8px 32px rgba(0,0,0,0.4); display:inline-block; width:100%; }
        #FormView1 table { width:100%; border-collapse:collapse; }
        #FormView1 table td { padding:10px 12px; vertical-align:middle; font-size:0.9rem; }
        #FormView1 table td:first-child { color:#8888aa; font-size:0.75rem; font-weight:600; letter-spacing:1.5px; text-transform:uppercase; width:160px; }
        #FormView1 a { display:inline-block; padding:10px 24px; border-radius:8px; font-size:0.88rem; font-weight:600; text-decoration:none; margin-right:10px; }
        #FormView1 a:first-of-type { background:linear-gradient(135deg,#e50914,#c00); color:#fff; }
        #FormView1 a:last-of-type { background:#13131a; color:#8888aa; border:1px solid #2a2a3d; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Add New Theater</h2>
        <asp:FormView ID="FormView1" runat="server"
            DataKeyNames="THEATER_ID"
            DataSourceID="SqlDataSource1"
            DefaultMode="Insert"
            OnItemInserted="FormView1_ItemInserted">
            <InsertItemTemplate>
                <table>
                    <tr><td>Theater ID</td><td><asp:TextBox ID="THEATER_IDTextBox" runat="server" Text='<%# Bind("THEATER_ID") %>' CssClass="form-control bg-dark text-light border-secondary" placeholder="e.g. 1" /></td></tr>
                    <tr><td>Theater Name</td><td><asp:TextBox ID="THEATER_NAMETextBox" runat="server" Text='<%# Bind("THEATER_NAME") %>' CssClass="form-control bg-dark text-light border-secondary" placeholder="e.g. Kumari Cinemas" /></td></tr>
                    <tr><td>Theater City</td><td><asp:TextBox ID="THEATER_CITYTextBox" runat="server" Text='<%# Bind("THEATER_CITY") %>' CssClass="form-control bg-dark text-light border-secondary" placeholder="e.g. Pokhara" /></td></tr>
                    <tr><td></td><td>
                        <asp:LinkButton ID="InsertButton" runat="server" CausesValidation="True" CommandName="Insert" Text="Add Theater" CssClass="btn btn-danger" />
                        <asp:LinkButton ID="InsertCancelButton" runat="server" CausesValidation="False" CommandName="Cancel" Text="Cancel" CssClass="btn btn-outline-secondary" />
                    </td></tr>
                </table>
            </InsertItemTemplate>
        </asp:FormView>

        <h2>All Theaters</h2>
        <asp:GridView ID="GridView1" runat="server"
            AutoGenerateColumns="False"
            DataKeyNames="THEATER_ID"
            DataSourceID="SqlDataSource1"
            BorderWidth="0" GridLines="None" Width="100%">
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" EditText="Edit" DeleteText="Delete" UpdateText="Save" CancelText="Cancel" />
                <asp:BoundField DataField="THEATER_ID"   HeaderText="THEATER ID"   ReadOnly="True" />
                <asp:BoundField DataField="THEATER_NAME" HeaderText="THEATER NAME" />
                <asp:BoundField DataField="THEATER_CITY" HeaderText="CITY" />
            </Columns>
        </asp:GridView>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT * FROM THEATER"
            InsertCommand="INSERT INTO THEATER VALUES (:THEATER_ID,:THEATER_NAME,:THEATER_CITY)"
            UpdateCommand="UPDATE THEATER SET THEATER_NAME=:THEATER_NAME, THEATER_CITY=:THEATER_CITY WHERE THEATER_ID=:THEATER_ID"
            DeleteCommand="DELETE FROM THEATER WHERE THEATER_ID=:THEATER_ID">
            <InsertParameters>
                <asp:Parameter Name="THEATER_ID" />
                <asp:Parameter Name="THEATER_NAME" />
                <asp:Parameter Name="THEATER_CITY" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="THEATER_NAME" />
                <asp:Parameter Name="THEATER_CITY" />
                <asp:Parameter Name="THEATER_ID" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="THEATER_ID" />
            </DeleteParameters>
        </asp:SqlDataSource>
    </form>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>


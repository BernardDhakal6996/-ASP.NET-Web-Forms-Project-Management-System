<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Milestone Management</title>
    <link href="/content/bootstrap.min.css" rel="stylesheet" />
    <style>
        .table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 20px;
        }

        .table th, .table td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .table th {
            background-color: #007bff;
            color: white;
        }

        .table-striped tbody tr:nth-of-type(odd) {
            background-color: #f9f9f9;
        }

        .table-hover tbody tr:hover {
            background-color: #f1f1f1;
        }

        .form-group {
            width: 40%;
            margin: 20px auto;
            padding: 20px;
            border-radius: 10px;
            background: white;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }

        .form-group input {
            width: 100%;
            padding: 8px;
            margin: 8px 0;
            border: 1px solid #ddd;
            border-radius: 5px;
        }

        .form-group .btn-insert, .form-group .btn-update {
            background-color: #007bff;
            color: white;
            padding: 8px 15px;
            border-radius: 5px;
            text-decoration: none;
        }

        .form-group .btn-insert:hover, .form-group .btn-update:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav mr-auto">
                <li class="nav-item active"><a class="nav-link" href="Dashboard.aspx">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="USERVIEW.aspx">USER AND PROJECT VIEW</a></li>
                <li class="nav-item"><a class="nav-link" href="Users.aspx">USERS</a></li>
                <li class="nav-item"><a class="nav-link" href="Project.aspx">Project</a></li>
                <li class="nav-item"><a class="nav-link" href="Top 3.aspx">Top3 performers</a></li>
                <li class="nav-item"><a class="nav-link" href="Subtask and User view.aspx">Subtask and User</a></li>
            </ul>
        </div>
    </nav>

    <form id="form1" runat="server">
        <asp:GridView ID="GridView1" CssClass="table table-striped table-hover"
            runat="server" AutoGenerateColumns="False" DataKeyNames="MILESTONE_ID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                <asp:BoundField DataField="MILESTONE_ID" HeaderText="MILESTONE_ID" ReadOnly="True" />
                <asp:BoundField DataField="MILESTONE_NAME" HeaderText="MILESTONE_NAME" />
                <asp:BoundField DataField="MILESTONE_DUEDATE" HeaderText="MILESTONE_DUEDATE" DataFormatString="{0:yyyy-MM-dd}" HtmlEncode="false" />
                <asp:BoundField DataField="PROJECT_ID" HeaderText="PROJECT_ID" />
            </Columns>
        </asp:GridView>

        <asp:FormView ID="FormView1" CssClass="form-group" runat="server" DataKeyNames="MILESTONE_ID" DataSourceID="SqlDataSource1">
            <EditItemTemplate>
                MILESTONE_ID:
                <asp:Label ID="MILESTONE_IDLabel1" runat="server" Text='<%# Eval("MILESTONE_ID") %>' CssClass="form-control" /><br />
                MILESTONE_NAME:
                <asp:TextBox ID="MILESTONE_NAMETextBox" runat="server" Text='<%# Bind("MILESTONE_NAME") %>' CssClass="form-control" /><br />
                MILESTONE_DUEDATE:
                <asp:TextBox ID="MILESTONE_DUEDATETextBox" runat="server"
                             Text='<%# Bind("MILESTONE_DUEDATE", "{0:yyyy-MM-dd}") %>'
                             TextMode="Date" CssClass="form-control" /><br />
                PROJECT_ID:
                <asp:TextBox ID="PROJECT_IDTextBox" runat="server" Text='<%# Bind("PROJECT_ID") %>' CssClass="form-control" /><br />
                <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update" Text="Update" CssClass="btn btn-update" />
                <asp:LinkButton ID="UpdateCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
            </EditItemTemplate>

            <InsertItemTemplate>
                MILESTONE_ID:
                <asp:TextBox ID="MILESTONE_IDTextBox" runat="server" Text='<%# Bind("MILESTONE_ID") %>' CssClass="form-control" /><br />
                MILESTONE_NAME:
                <asp:TextBox ID="MILESTONE_NAMETextBox" runat="server" Text='<%# Bind("MILESTONE_NAME") %>' CssClass="form-control" /><br />
                MILESTONE_DUEDATE:
                <asp:TextBox ID="MILESTONE_DUEDATETextBox" runat="server"
                             Text='<%# Bind("MILESTONE_DUEDATE") %>'
                             TextMode="Date" CssClass="form-control" /><br />
                PROJECT_ID:
                <asp:TextBox ID="PROJECT_IDTextBox" runat="server" Text='<%# Bind("PROJECT_ID") %>' CssClass="form-control" /><br />
                <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Insert" CssClass="btn btn-insert" />
                <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-danger" />
            </InsertItemTemplate>

            <ItemTemplate>
                <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="New" CssClass="btn btn-info" />
            </ItemTemplate>
        </asp:FormView>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT MILESTONE_ID, MILESTONE_NAME, MILESTONE_DUEDATE, PROJECT_ID FROM MILESTONE"
            InsertCommand="INSERT INTO MILESTONE (MILESTONE_ID, MILESTONE_NAME, MILESTONE_DUEDATE, PROJECT_ID) VALUES (:MILESTONE_ID, :MILESTONE_NAME, :MILESTONE_DUEDATE, :PROJECT_ID)"
            UpdateCommand="UPDATE MILESTONE SET MILESTONE_NAME = :MILESTONE_NAME, MILESTONE_DUEDATE = :MILESTONE_DUEDATE, PROJECT_ID = :PROJECT_ID WHERE MILESTONE_ID = :MILESTONE_ID"
            DeleteCommand="DELETE FROM MILESTONE WHERE MILESTONE_ID = :MILESTONE_ID">
            <InsertParameters>
                <asp:Parameter Name="MILESTONE_ID" Type="Decimal" />
                <asp:Parameter Name="MILESTONE_NAME" Type="String" />
                <asp:Parameter Name="MILESTONE_DUEDATE" Type="DateTime" />
                <asp:Parameter Name="PROJECT_ID" Type="Decimal" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="MILESTONE_NAME" Type="String" />
                <asp:Parameter Name="MILESTONE_DUEDATE" Type="DateTime" />
                <asp:Parameter Name="PROJECT_ID" Type="Decimal" />
                <asp:Parameter Name="MILESTONE_ID" Type="Decimal" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="MILESTONE_ID" Type="Decimal" />
            </DeleteParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>

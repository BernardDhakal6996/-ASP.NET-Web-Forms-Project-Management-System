<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Subtask and User view.aspx.cs" Inherits="COURSEWORK.Subtask_and_User" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Subtask and User View</title>
    <link href="/content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background-color: #f8f9fa;
        }

        h2 {
            color: #343a40;
            margin-bottom: 20px;
            text-align: center;
        }

        .form-group label {
            font-weight: bold;
        }

        .navbar {
            margin-bottom: 20px;
        }

        .table thead th {
            background-color: #007bff;
            color: white;
            text-align: center;
        }

        .table td, .table th {
            text-align: center;
            vertical-align: middle;
        }

        .form-control {
            max-width: 300px;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <a class="navbar-brand" href="#">Project Manager</a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent"
            aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarSupportedContent">
            <ul class="navbar-nav mr-auto">
                <li class="nav-item active"><a class="nav-link" href="Dashboard.aspx">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="USERVIEW.aspx">User & Project View</a></li>
                <li class="nav-item"><a class="nav-link" href="Users.aspx">Users</a></li>
                <li class="nav-item"><a class="nav-link" href="Project.aspx">Projects</a></li>
                <li class="nav-item"><a class="nav-link" href="Top 3.aspx">Top Performers</a></li>
                <li class="nav-item"><a class="nav-link" href="Subtask and User view.aspx">Subtasks & Users</a></li>
            </ul>
        </div>
    </nav>

    <form id="form1" runat="server">
        <div class="container mt-4">
            <h2>Subtask and User View</h2>

            <div class="form-group">
                <label for="DropDownList1">Select User</label>
                <asp:DropDownList ID="DropDownList1" runat="server" AutoPostBack="True"
                    DataSourceID="SqlDataSource2" DataTextField="USER_NAME" DataValueField="USER_ID"
                    CssClass="form-control">
                </asp:DropDownList>

                <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                    ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                    SelectCommand="SELECT &quot;USER_ID&quot;, &quot;USER_NAME&quot; FROM &quot;User&quot;">
                </asp:SqlDataSource>
            </div>

            <div class="table-responsive">
                <asp:GridView ID="GridView1" runat="server" CssClass="table table-striped table-hover"
                    AutoGenerateColumns="False" DataKeyNames="USER_ID,SUBTASK_ID" DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:BoundField DataField="USER_ID" HeaderText="USER_ID" ReadOnly="True" />
                        <asp:BoundField DataField="USER_NAME" HeaderText="USER_NAME" />
                        <asp:BoundField DataField="SUBTASK_ID" HeaderText="SUBTASK_ID" ReadOnly="True" />
                        <asp:BoundField DataField="SUBTASK_NAME" HeaderText="SUBTASK_NAME" />
                        <asp:BoundField DataField="SUBTASK_SDATE" HeaderText="SUBTASK_SDATE" />
                        <asp:BoundField DataField="SUBTASK_EDATE" HeaderText="SUBTASK_EDATE" />
                        <asp:BoundField DataField="STATUS" HeaderText="STATUS" />
                    </Columns>
                </asp:GridView>

                <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                    ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                    SelectCommand="SELECT u.USER_ID, u.USER_NAME, s.SUBTASK_ID, s.SUBTASK_NAME, s.SUBTASK_SDATE, s.SUBTASK_EDATE, s.STATUS FROM &quot;User&quot; u, &quot;Subtask-User&quot; su, SUBTASK s WHERE u.USER_ID = su.USER_ID AND su.SUBTASK_ID = s.SUBTASK_ID AND (u.USER_ID = :user_id) ORDER BY u.USER_ID, s.SUBTASK_ID">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="DropDownList1" Name="user_id" PropertyName="SelectedValue" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </div>
        </div>
    </form>
</body>
</html>

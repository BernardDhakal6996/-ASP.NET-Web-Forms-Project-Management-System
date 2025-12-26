<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Milestone Project.aspx.cs" Inherits="COURSEWORK.Milestone_Project" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Milestone Project View</title>
    <link href="/content/bootstrap.min.css" rel="stylesheet" />
    <style>
        .container {
            margin-top: 40px;
        }
        .form-select {
            margin-bottom: 20px;
            width: 300px;
        }
        .table th {
            background-color: #007bff;
            color: white;
            text-align: center;
        }
        .table td {
            text-align: center;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <a class="navbar-brand" href="#"></a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNavDropdown">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNavDropdown">
            <ul class="navbar-nav mr-auto">
                <li class="nav-item"><a class="nav-link" href="Dashboard.aspx">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="USERVIEW.aspx">User & Project View</a></li>
                <li class="nav-item"><a class="nav-link" href="Users.aspx">Users</a></li>
                <li class="nav-item"><a class="nav-link" href="Project.aspx">Project</a></li>
                <li class="nav-item"><a class="nav-link" href="Top 3.aspx">Top 3 Performers</a></li>
                <li class="nav-item"><a class="nav-link" href="Subtask and User view.aspx">Subtask & User</a></li>
            </ul>
        </div>
    </nav>

    <form id="form1" runat="server">
        <div class="container">
            <!-- Dropdown -->
            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select form-control" AutoPostBack="True"
                DataSourceID="SqlDataSource2" DataTextField="PROJECT_NAME" DataValueField="PROJECT_ID">
            </asp:DropDownList>

            <!-- GridView -->
            <asp:GridView ID="GridView1" CssClass="table table-bordered table-hover table-striped" runat="server"
                AutoGenerateColumns="False" DataKeyNames="PROJECT_ID,MILESTONE_ID" DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:BoundField DataField="PROJECT_ID" HeaderText="PROJECT_ID" ReadOnly="True" />
                    <asp:BoundField DataField="PROJECT_NAME" HeaderText="PROJECT_NAME" />
                    <asp:BoundField DataField="PROJECT_SDATE" HeaderText="PROJECT_SDATE" />
                    <asp:BoundField DataField="PROJECT_EDATE" HeaderText="PROJECT_EDATE" />
                    <asp:BoundField DataField="STATUS" HeaderText="STATUS" />
                    <asp:BoundField DataField="MILESTONE_ID" HeaderText="MILESTONE_ID" ReadOnly="True" />
                    <asp:BoundField DataField="MILESTONE_NAME" HeaderText="MILESTONE_NAME" />
                    <asp:BoundField DataField="MILESTONE_DUEDATE" HeaderText="MILESTONE_DUEDATE" />
                </Columns>
            </asp:GridView>

            <!-- Data Sources -->
            <asp:SqlDataSource ID="SqlDataSource2" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT PROJECT_ID, PROJECT_NAME FROM PROJECT">
            </asp:SqlDataSource>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand="SELECT p.PROJECT_ID, p.PROJECT_NAME, p.PROJECT_SDATE, p.PROJECT_EDATE, p.STATUS, m.MILESTONE_ID, m.MILESTONE_NAME, m.MILESTONE_DUEDATE 
                               FROM PROJECT p, MILESTONE m 
                               WHERE p.PROJECT_ID = m.PROJECT_ID AND (p.PROJECT_ID = :project_id)">
                <SelectParameters>
                    <asp:ControlParameter ControlID="DropDownList1" Name="project_id" PropertyName="SelectedValue" />
                </SelectParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>

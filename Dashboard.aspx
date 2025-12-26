
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Dashboard Overview</title>
    <link href="Content/bootstrap.min.css" rel="stylesheet" />
    <style>
        .card-metric {
            border-left: 5px solid #007bff;
            border-radius: 0.5rem;
            padding: 1rem;
            margin-bottom: 1rem;
            background-color: #fff;
            box-shadow: 0 0 10px rgba(0,0,0,0.05);
        }
        .card-metric h6 {
            font-size: 0.9rem;
            text-transform: uppercase;
            color: #777;
        }
        .card-metric p {
            font-size: 1.75rem;
            font-weight: bold;
            margin: 0;
        }
    </style>
</head>
 <nav class="navbar navbar-expand-lg navbar-light bg-light">
     <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
         <span class="navbar-toggler-icon"></span>
     </button>

     <div class="collapse navbar-collapse" id="navbarSupportedContent">
         <ul class="navbar-nav mr-auto">
             <li class="nav-item active">
                 <a class="nav-link" href="Dashboard.aspx">Dashboard</a>
             </li>
             <li class="nav-item">
                 <a class="nav-link" href="USERVIEW.aspx">USER AND PROJECT VIEW</a>
             </li>
             <li class="nav-item">
                 <a class="nav-link" href="Users.aspx">USERS</a>
             </li>
             <li class="nav-item">
                 <a class="nav-link" href="Project.aspx">Project</a>
             </li>
             <li class="nav-item">
                 <a class="nav-link" href="Top 3.aspx">Top3 performers</a>
             </li>
             <li class="nav-item">
                 <a class="nav-link" href="Subtask and User view.aspx">Subtask and User</a>
             </li>
             <li class="nav-item">
    <a class="nav-link" href="Milestone Project.aspx">Milestone and Project</a>
</li>
         </ul>
         <form class="form-inline my-2 my-lg-0">
         </form>
     </div>
 </nav>
<body>
    <form id="form1" runat="server">
        <div class="container mt-5">
            <h2 class="mb-4">Dashboard Overview</h2>
            <p>&nbsp;</p>

            <!-- Metric Cards -->
            <div class="row text-center">
                <div class="col-md-4">
                    <div class="card-metric border-primary">
                        <asp:FormView ID="FormViewProjects" runat="server" DataSourceID="SqlDataSource1">
                            <ItemTemplate>
                                <h6>Total Projects</h6>
                                <p><%# Eval("project_count") %></p>
                            </ItemTemplate>
                        </asp:FormView>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card-metric border-info">
                        <asp:FormView ID="FormViewUsers" runat="server" DataSourceID="SqlDataSource2">
                            <ItemTemplate>
                                <h6>Total Users</h6>
                                <p><%# Eval("user_count") %></p>
                            </ItemTemplate>
                        </asp:FormView>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card-metric border-warning">
                        <asp:FormView ID="FormViewSubtasks" runat="server" DataSourceID="SqlDataSource3">
                            <ItemTemplate>
                                <h6>Total Subtasks</h6>
                                <p><%# Eval("subtask_count") %></p>
                            </ItemTemplate>
                        </asp:FormView>
                    </div>
                </div>
            </div>

            <!-- Charts -->
            <div class="row mt-4">
                <div class="col-md-6">
                    <h5>Project Status Distribution</h5>
                    <asp:Chart ID="ChartProjects" runat="server" DataSourceID="SqlDataSourceProjectStatus">
                        <Series>
                            <asp:Series Name="Series1" ChartType="Column" XValueMember="STATUS" YValueMembers="PROJECT_COUNT" />
                        </Series>
                        <ChartAreas>
                            <asp:ChartArea Name="ChartArea1" />
                        </ChartAreas>
                    </asp:Chart>
                </div>
                <div class="col-md-6">
                    <h5>Task Status Distribution</h5>
                    <asp:Chart ID="ChartTasks" runat="server" DataSourceID="SqlDataSourceTaskStatus">
                        <Series>
                            <asp:Series Name="Series1" ChartType="Pie" XValueMember="STATUS" YValueMembers="TASK_COUNT" ChartArea="ChartArea1" />
                        </Series>
                        <ChartAreas>
                            <asp:ChartArea Name="ChartArea1" />
                        </ChartAreas>
                    </asp:Chart>
                    v</div>
            </div>
        </div>

        <!-- Data Sources -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT COUNT(*) AS project_count FROM PROJECT" />

        <asp:SqlDataSource ID="SqlDataSource2" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand='SELECT COUNT(*) AS user_count FROM "User"' />

        <asp:SqlDataSource ID="SqlDataSource3" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT COUNT(*) AS subtask_count FROM SUBTASK" />

        <asp:SqlDataSource ID="SqlDataSourceProjectStatus" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT STATUS, COUNT(*) AS PROJECT_COUNT FROM PROJECT GROUP BY STATUS" />

        <asp:SqlDataSource ID="SqlDataSourceTaskStatus" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT STATUS, COUNT(*) AS TASK_COUNT FROM TASK GROUP BY STATUS" />
    </form>
</body>
</html>

<head runat="server">
    <link href="/content/bootstrap.min.css" rel="stylesheet" />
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

    </ul>
    <form class="form-inline my-2 my-lg-0">
     
    </form>
  </div>
</nav>
    <style>
        /* General page styling */
        body {
            background-color: #f8f9fa;
            font-family: Arial, sans-serif;
            padding: 20px;
        }

        /* Navbar styling */
       
        /* Dropdown styling */
        .dropdown-container {
            margin-bottom: 20px;
        }

        #DropDownList1 {
            width: 100%;
            max-width: 400px;
            padding: 10px;
            border-radius: 8px;
            border: 1px solid #ced4da;
            background-color: white;
            color: #495057;
            font-size: 16px;
            transition: all 0.3s ease-in-out;
            box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
        }

        #DropDownList1:hover, #DropDownList1:focus {
            border-color: #17a2b8;
            outline: none;
            box-shadow: 0px 4px 8px rgba(23, 162, 184, 0.3);
        }

        /* GridView styling */
        #GridView1 {
            margin-top: 20px;
            border-radius: 10px;
            overflow: hidden;
        }

        .GridViewHeader {
            background-color: #17a2b8 !important;
            color: white !important;
            font-weight: bold;
            text-align: center;
        }

        .GridViewRow {
            background-color: white;
            text-align: center;
        }

        .GridViewRow:nth-child(even) {
            background-color: #f1f1f1;
        }

        .GridViewRow:hover {
            background-color: #d1ecf1;
            transition: 0.3s;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="dropdown-container">
            <label for="DropDownList1" class="form-label font-weight-bold">Select Project:</label>
            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-control" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="PROJECT_NAME" DataValueField="PROJECT_ID"></asp:DropDownList>
        </div>
        <asp:GridView ID="GridView1" runat="server" CssClass="table table-bordered table-hover" DataSourceID="SqlDataSource2">
            <HeaderStyle CssClass="GridViewHeader" />
            <RowStyle CssClass="GridViewRow" />
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT * FROM ( SELECT p.PROJECT_ID, p.PROJECT_NAME, u.USER_ID, u.USER_NAME, COUNT(t.TASK_ID) AS COMPLETED_TASKS FROM PROJECT p JOIN &quot;Task-Project-User&quot; upt ON p.PROJECT_ID = upt.PROJECT_ID JOIN &quot;User&quot; u ON upt.USER_ID = u.USER_ID JOIN TASK t ON upt.TASK_ID = t.TASK_ID WHERE p.PROJECT_ID = :PROJECT_ID AND t.STATUS = 'Completed' GROUP BY p.PROJECT_ID, p.PROJECT_NAME, u.USER_ID, u.USER_NAME ORDER BY COMPLETED_TASKS DESC ) WHERE ROWNUM &lt;= 3">
            <SelectParameters>
                <asp:ControlParameter ControlID="DropDownList1" Name="PROJECT_ID" PropertyName="SelectedValue" />
            </SelectParameters>
        </asp:SqlDataSource>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;PROJECT_ID&quot;, &quot;PROJECT_NAME&quot; FROM &quot;PROJECT&quot;"></asp:SqlDataSource>
    </form>
</body>

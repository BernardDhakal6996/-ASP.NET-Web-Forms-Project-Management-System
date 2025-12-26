<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Subtask-User.aspx.cs" Inherits="COURSEWORK.Subtask_User" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link href =" /content/bootstrap.min.css" rel="stylesheet" />
    <title></title>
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

    </ul>
    <form class="form-inline my-2 my-lg-0">
     
    </form>
  </div>
</nav>
<body>
    <form id="form1" runat="server">
        <div>
        </div>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="SUBTASK_ID,USER_ID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:BoundField DataField="SUBTASK_ID" HeaderText="SUBTASK_ID" ReadOnly="True" SortExpression="SUBTASK_ID" />
                <asp:BoundField DataField="USER_ID" HeaderText="USER_ID" ReadOnly="True" SortExpression="USER_ID" />
            </Columns>
        </asp:GridView>
        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" DeleteCommand="DELETE FROM &quot;Subtask-User&quot; WHERE &quot;SUBTASK_ID&quot; = :SUBTASK_ID AND &quot;USER_ID&quot; = :USER_ID" InsertCommand="INSERT INTO &quot;Subtask-User&quot; (&quot;SUBTASK_ID&quot;, &quot;USER_ID&quot;) VALUES (:SUBTASK_ID, :USER_ID)" ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>" SelectCommand="SELECT &quot;SUBTASK_ID&quot;, &quot;USER_ID&quot; FROM &quot;Subtask-User&quot;">
            <DeleteParameters>
                <asp:Parameter Name="SUBTASK_ID" Type="Decimal" />
                <asp:Parameter Name="USER_ID" Type="Decimal" />
            </DeleteParameters>
            <InsertParameters>
                <asp:Parameter Name="SUBTASK_ID" Type="Decimal" />
                <asp:Parameter Name="USER_ID" Type="Decimal" />
            </InsertParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>

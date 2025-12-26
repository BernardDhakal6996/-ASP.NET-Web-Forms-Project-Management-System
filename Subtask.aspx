<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Subtask.aspx.cs" Inherits="COURSEWORK.Subtask" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Subtask Management</title>
    <link href="/content/bootstrap.min.css" rel="stylesheet" />
    <style>
        .table {
            margin-top: 30px;
        }

        .table th {
            background-color: #007bff;
            color: white;
            text-align: center;
        }

        .table td {
            text-align: center;
        }

        .form-control {
            margin-bottom: 10px;
        }

        .btn {
            margin-top: 10px;
            margin-right: 6px;
            border-radius: 20px;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <a class="navbar-brand" href="#">Project Manager</a>
        <div class="collapse navbar-collapse">
            <ul class="navbar-nav mr-auto">
                <li class="nav-item"><a class="nav-link" href="Dashboard.aspx">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="USERVIEW.aspx">User & Project View</a></li>
                <li class="nav-item"><a class="nav-link" href="Users.aspx">Users</a></li>
                <li class="nav-item"><a class="nav-link" href="Project.aspx">Projects</a></li>
                <li class="nav-item"><a class="nav-link" href="Top 3.aspx">Top Performers</a></li>
                <li class="nav-item"><a class="nav-link" href="Subtask and User view.aspx">Subtasks & Users</a></li>
            </ul>
        </div>
    </nav>

    <form id="form1" runat="server" class="container mt-4">
        <asp:GridView ID="GridView1" runat="server" CssClass="table table-striped table-hover"
            AutoGenerateColumns="False" DataKeyNames="SUBTASK_ID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                <asp:BoundField DataField="SUBTASK_ID" HeaderText="SUBTASK_ID" ReadOnly="True" />
                <asp:BoundField DataField="SUBTASK_NAME" HeaderText="SUBTASK_NAME" />
                <asp:BoundField DataField="SUBTASK_SDATE" HeaderText="SUBTASK_SDATE" />
                <asp:BoundField DataField="SUBTASK_EDATE" HeaderText="SUBTASK_EDATE" />
                <asp:BoundField DataField="STATUS" HeaderText="STATUS" />
                <asp:BoundField DataField="TASK_ID" HeaderText="TASK_ID" />
            </Columns>
        </asp:GridView>

        <asp:FormView ID="FormView1" runat="server" DataKeyNames="SUBTASK_ID" DataSourceID="SqlDataSource1">
            <EditItemTemplate>
                <label>SUBTASK_ID:</label>
                <asp:Label ID="SUBTASK_IDLabel1" runat="server" Text='<%# Eval("SUBTASK_ID") %>' CssClass="form-control" />
                <label>SUBTASK_NAME:</label>
                <asp:TextBox ID="SUBTASK_NAMETextBox" runat="server" Text='<%# Bind("SUBTASK_NAME") %>' CssClass="form-control" />
                <label>SUBTASK_SDATE:</label>
                <asp:TextBox ID="SUBTASK_SDATETextBox" runat="server" Text='<%# Bind("SUBTASK_SDATE") %>' CssClass="form-control" />
                <label>SUBTASK_EDATE:</label>
                <asp:TextBox ID="SUBTASK_EDATETextBox" runat="server" Text='<%# Bind("SUBTASK_EDATE") %>' CssClass="form-control" />
                <label>STATUS:</label>
                <asp:TextBox ID="STATUSTextBox" runat="server" Text='<%# Bind("STATUS") %>' CssClass="form-control" />
                <label>TASK_ID:</label>
                <asp:TextBox ID="TASK_IDTextBox" runat="server" Text='<%# Bind("TASK_ID") %>' CssClass="form-control" />
                <br />
                <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update" Text="Update" CssClass="btn btn-success" />
                <asp:LinkButton ID="UpdateCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
            </EditItemTemplate>

            <InsertItemTemplate>
                <label>SUBTASK_ID:</label>
                <asp:TextBox ID="SUBTASK_IDTextBox" runat="server" Text='<%# Bind("SUBTASK_ID") %>' CssClass="form-control" />
                <label>SUBTASK_NAME:</label>
                <asp:TextBox ID="SUBTASK_NAMETextBox" runat="server" Text='<%# Bind("SUBTASK_NAME") %>' CssClass="form-control" />
                <label>SUBTASK_SDATE:</label>
                <asp:TextBox ID="SUBTASK_SDATETextBox" runat="server" Text='<%# Bind("SUBTASK_SDATE") %>' CssClass="form-control" />
                <label>SUBTASK_EDATE:</label>
                <asp:TextBox ID="SUBTASK_EDATETextBox" runat="server" Text='<%# Bind("SUBTASK_EDATE") %>' CssClass="form-control" />
                <label>STATUS:</label>
                <asp:TextBox ID="STATUSTextBox" runat="server" Text='<%# Bind("STATUS") %>' CssClass="form-control" />
                <label>TASK_ID:</label>
                <asp:TextBox ID="TASK_IDTextBox" runat="server" Text='<%# Bind("TASK_ID") %>' CssClass="form-control" />
                <br />
                <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Insert" CssClass="btn btn-primary" />
                <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-danger" />
            </InsertItemTemplate>

            <ItemTemplate>
                <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="New Subtask" CssClass="btn btn-info" />
            </ItemTemplate>
        </asp:FormView>

        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT SUBTASK_ID, SUBTASK_NAME, SUBTASK_SDATE, SUBTASK_EDATE, STATUS, TASK_ID FROM SUBTASK"
            InsertCommand="INSERT INTO SUBTASK (SUBTASK_ID, SUBTASK_NAME, SUBTASK_SDATE, SUBTASK_EDATE, STATUS, TASK_ID) VALUES (:SUBTASK_ID, :SUBTASK_NAME, :SUBTASK_SDATE, :SUBTASK_EDATE, :STATUS, :TASK_ID)"
            UpdateCommand="UPDATE SUBTASK SET SUBTASK_NAME = :SUBTASK_NAME, SUBTASK_SDATE = :SUBTASK_SDATE, SUBTASK_EDATE = :SUBTASK_EDATE, STATUS = :STATUS, TASK_ID = :TASK_ID WHERE SUBTASK_ID = :SUBTASK_ID"
            DeleteCommand="DELETE FROM SUBTASK WHERE SUBTASK_ID = :SUBTASK_ID">
            <InsertParameters>
                <asp:Parameter Name="SUBTASK_ID" Type="Decimal" />
                <asp:Parameter Name="SUBTASK_NAME" Type="String" />
                <asp:Parameter Name="SUBTASK_SDATE" Type="DateTime" />
                <asp:Parameter Name="SUBTASK_EDATE" Type="DateTime" />
                <asp:Parameter Name="STATUS" Type="String" />
                <asp:Parameter Name="TASK_ID" Type="Decimal" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="SUBTASK_NAME" Type="String" />
                <asp:Parameter Name="SUBTASK_SDATE" Type="DateTime" />
                <asp:Parameter Name="SUBTASK_EDATE" Type="DateTime" />
                <asp:Parameter Name="STATUS" Type="String" />
                <asp:Parameter Name="TASK_ID" Type="Decimal" />
                <asp:Parameter Name="SUBTASK_ID" Type="Decimal" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="SUBTASK_ID" Type="Decimal" />
            </DeleteParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>

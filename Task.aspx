<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Task.aspx.cs" Inherits="COURSEWORK.Task" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Task Management</title>
    <link href="/content/bootstrap.min.css" rel="stylesheet" />
    <style>
        body {
            background-color: #f8f9fa;
        }

        .navbar {
            margin-bottom: 20px;
        }

        h2 {
            text-align: center;
            margin-top: 20px;
            color: #343a40;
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
            width: 100%;
        }

        .btn {
            margin-top: 10px;
            margin-right: 6px;
            border-radius: 20px;
        }

        .form-section {
            margin-top: 30px;
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <a class="navbar-brand" href="#">Project Manager</a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse">
            <ul class="navbar-nav mr-auto">
                <li class="nav-item"><a class="nav-link" href="Dashboard.aspx">Dashboard</a></li>
                <li class="nav-item"><a class="nav-link" href="USERVIEW.aspx">User & Project View</a></li>
                <li class="nav-item"><a class="nav-link" href="Users.aspx">Users</a></li>
                <li class="nav-item"><a class="nav-link" href="Project.aspx">Projects</a></li>
                <li class="nav-item"><a class="nav-link" href="Top 3.aspx">Top Performers</a></li>
                <li class="nav-item"><a class="nav-link" href="Subtask and User view.aspx">Subtasks & Users</a></li>
                <li class="nav-item active"><a class="nav-link" href="Task.aspx">Tasks</a></li>
            </ul>
        </div>
    </nav>

    <form id="form1" runat="server" class="container">
        <h2>Task Management</h2>

        <!-- GridView -->
        <asp:GridView ID="GridView1" CssClass="table table-striped table-hover"
            runat="server" AutoGenerateColumns="False" DataKeyNames="TASK_ID" DataSourceID="SqlDataSource1">
            <Columns>
                <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                <asp:BoundField DataField="TASK_ID" HeaderText="TASK_ID" ReadOnly="True" />
                <asp:BoundField DataField="TASK_NAME" HeaderText="TASK_NAME" />
                <asp:BoundField DataField="TASK_SDATE" HeaderText="TASK_SDATE" />
                <asp:BoundField DataField="TASK_EDATE" HeaderText="TASK_EDATE" />
                <asp:BoundField DataField="STATUS" HeaderText="STATUS" />
            </Columns>
        </asp:GridView>

        <!-- FormView -->
        <div class="form-section">
            <asp:FormView ID="FormView1" runat="server" DataKeyNames="TASK_ID" DataSourceID="SqlDataSource1">
                <EditItemTemplate>
                    <label>TASK_ID:</label>
                    <asp:Label ID="TASK_IDLabel1" runat="server" Text='<%# Eval("TASK_ID") %>' CssClass="form-control" />
                    <label>TASK_NAME:</label>
                    <asp:TextBox ID="TASK_NAMETextBox" runat="server" Text='<%# Bind("TASK_NAME") %>' CssClass="form-control" />
                    <label>TASK_SDATE:</label>
                    <asp:TextBox ID="TASK_SDATETextBox" runat="server" Text='<%# Bind("TASK_SDATE") %>' CssClass="form-control" />
                    <label>TASK_EDATE:</label>
                    <asp:TextBox ID="TASK_EDATETextBox" runat="server" Text='<%# Bind("TASK_EDATE") %>' CssClass="form-control" />
                    <label>STATUS:</label>
                    <asp:TextBox ID="STATUSTextBox" runat="server" Text='<%# Bind("STATUS") %>' CssClass="form-control" />
                    <br />
                    <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update" Text="Update" CssClass="btn btn-success" />
                    <asp:LinkButton ID="UpdateCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                </EditItemTemplate>

                <InsertItemTemplate>
                    <label>TASK_ID:</label>
                    <asp:TextBox ID="TASK_IDTextBox" runat="server" Text='<%# Bind("TASK_ID") %>' CssClass="form-control" />
                    <label>TASK_NAME:</label>
                    <asp:TextBox ID="TASK_NAMETextBox" runat="server" Text='<%# Bind("TASK_NAME") %>' CssClass="form-control" />
                    <label>TASK_SDATE:</label>
                    <asp:TextBox ID="TASK_SDATETextBox" runat="server" Text='<%# Bind("TASK_SDATE") %>' CssClass="form-control" />
                    <label>TASK_EDATE:</label>
                    <asp:TextBox ID="TASK_EDATETextBox" runat="server" Text='<%# Bind("TASK_EDATE") %>' CssClass="form-control" />
                    <label>STATUS:</label>
                    <asp:TextBox ID="STATUSTextBox" runat="server" Text='<%# Bind("STATUS") %>' CssClass="form-control" />
                    <br />
                    <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Insert" CssClass="btn btn-primary" />
                    <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-danger" />
                </InsertItemTemplate>

                <ItemTemplate>
                    <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="Add New Task" CssClass="btn btn-info" />
                </ItemTemplate>
            </asp:FormView>
        </div>

        <!-- SQL Data Source -->
        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
            ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
            ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
            SelectCommand="SELECT TASK_ID, TASK_NAME, TASK_SDATE, TASK_EDATE, STATUS FROM TASK"
            InsertCommand="INSERT INTO TASK (TASK_ID, TASK_NAME, TASK_SDATE, TASK_EDATE, STATUS) VALUES (:TASK_ID, :TASK_NAME, :TASK_SDATE, :TASK_EDATE, :STATUS)"
            UpdateCommand="UPDATE TASK SET TASK_NAME = :TASK_NAME, TASK_SDATE = :TASK_SDATE, TASK_EDATE = :TASK_EDATE, STATUS = :STATUS WHERE TASK_ID = :TASK_ID"
            DeleteCommand="DELETE FROM TASK WHERE TASK_ID = :TASK_ID">
            <InsertParameters>
                <asp:Parameter Name="TASK_ID" Type="Decimal" />
                <asp:Parameter Name="TASK_NAME" Type="String" />
                <asp:Parameter Name="TASK_SDATE" Type="DateTime" />
                <asp:Parameter Name="TASK_EDATE" Type="DateTime" />
                <asp:Parameter Name="STATUS" Type="String" />
            </InsertParameters>
            <UpdateParameters>
                <asp:Parameter Name="TASK_NAME" Type="String" />
                <asp:Parameter Name="TASK_SDATE" Type="DateTime" />
                <asp:Parameter Name="TASK_EDATE" Type="DateTime" />
                <asp:Parameter Name="STATUS" Type="String" />
                <asp:Parameter Name="TASK_ID" Type="Decimal" />
            </UpdateParameters>
            <DeleteParameters>
                <asp:Parameter Name="TASK_ID" Type="Decimal" />
            </DeleteParameters>
        </asp:SqlDataSource>
    </form>
</body>
</html>

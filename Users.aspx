<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Users.aspx.cs" Inherits="COURSEWORK.Users" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Users</title>
    <link href="/content/bootstrap.min.css" rel="stylesheet" />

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

    <style>
    .form-group {
        margin-bottom: 1.5rem;
    }

    .form-control {
        width: 100%;
        border-radius: 0.375rem;
    }

    .table {
        margin-top: 30px;
        border: 1px solid #dee2e6;
        border-radius: 0.5rem;
        overflow: hidden;
        background-color: #fff;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.04);
    }

    .table th {
        background: linear-gradient(90deg, #007bff, #00c6ff);
        color: white;
        font-weight: 600;
        text-align: center;
        vertical-align: middle;
        padding: 12px;
    }

    .table td {
        text-align: center;
        vertical-align: middle;
        padding: 12px;
    }

    .table-hover tbody tr:hover {
        background-color: #f8f9fa;
    }

    .btn {
        border-radius: 20px;
        font-weight: 500;
        padding: 6px 16px;
        transition: all 0.2s ease-in-out;
        box-shadow: 0 4px 6px rgba(0,0,0,0.05);
    }

    .btn-primary {
        background-color: #007bff;
        border-color: #007bff;
    }

    .btn-primary:hover {
        background-color: #0069d9;
    }

    .btn-success {
        background-color: #28a745;
        border-color: #28a745;
    }

    .btn-success:hover {
        background-color: #218838;
    }

    .btn-danger {
        background-color: #dc3545;
        border-color: #dc3545;
    }

    .btn-danger:hover {
        background-color: #c82333;
    }

    .btn-secondary {
        background-color: #6c757d;
        border-color: #6c757d;
    }

    .btn-secondary:hover {
        background-color: #5a6268;
    }

    .btn-info {
        background-color: #17a2b8;
        border-color: #17a2b8;
    }

    .btn-info:hover {
        background-color: #138496;
    }

    label {
        font-weight: 500;
    }

    .form-buttons {
        margin-top: 10px;
    }

    .form-buttons .btn {
        margin-right: 8px;
    }
</style>

</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <!-- GridView -->
            <asp:GridView ID="GridView1" CssClass="table table-striped table-hover" runat="server" AutoGenerateColumns="False" DataKeyNames="USER_ID" DataSourceID="SqlDataSource1">
                <Columns>
                    <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
                    <asp:BoundField DataField="USER_ID" HeaderText="USER_ID" ReadOnly="True" SortExpression="USER_ID" />
                    <asp:BoundField DataField="USER_NAME" HeaderText="USER_NAME" SortExpression="USER_NAME" />
                    <asp:BoundField DataField="USER_PHONE" HeaderText="USER_PHONE" SortExpression="USER_PHONE" />
                    <asp:BoundField DataField="USER_EMAIL" HeaderText="USER_EMAIL" SortExpression="USER_EMAIL" />
                </Columns>
            </asp:GridView>

            <!-- FormView -->
            <div class="form-container">
                <asp:FormView ID="FormView1" runat="server" DataKeyNames="USER_ID" DataSourceID="SqlDataSource1">
                    <EditItemTemplate>
                        <div class="form-group">
                            <label>USER_ID:</label>
                            <asp:Label ID="USER_IDLabel1" runat="server" Text='<%# Eval("USER_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="form-group">
                            <label>USER_NAME:</label>
                            <asp:TextBox ID="USER_NAMETextBox" runat="server" Text='<%# Bind("USER_NAME") %>' CssClass="form-control" />
                        </div>
                        <div class="form-group">
                            <label>USER_PHONE:</label>
                            <asp:TextBox ID="USER_PHONETextBox" runat="server" Text='<%# Bind("USER_PHONE") %>' CssClass="form-control" />
                        </div>
                        <div class="form-group">
                            <label>USER_EMAIL:</label>
                            <asp:TextBox ID="USER_EMAILTextBox" runat="server" Text='<%# Bind("USER_EMAIL") %>' CssClass="form-control" />
                        </div>
                        <div class="form-buttons">
                            <asp:LinkButton ID="UpdateButton" runat="server" CommandName="Update" Text="Update" CssClass="btn btn-primary" />
                            <asp:LinkButton ID="UpdateCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-secondary" />
                        </div>
                    </EditItemTemplate>

                    <InsertItemTemplate>
                        <div class="form-group">
                            <label>USER_ID:</label>
                            <asp:TextBox ID="USER_IDTextBox" runat="server" Text='<%# Bind("USER_ID") %>' CssClass="form-control" />
                        </div>
                        <div class="form-group">
                            <label>USER_NAME:</label>
                            <asp:TextBox ID="USER_NAMETextBox" runat="server" Text='<%# Bind("USER_NAME") %>' CssClass="form-control" />
                        </div>
                        <div class="form-group">
                            <label>USER_PHONE:</label>
                            <asp:TextBox ID="USER_PHONETextBox" runat="server" Text='<%# Bind("USER_PHONE") %>' CssClass="form-control" />
                        </div>
                        <div class="form-group">
                            <label>USER_EMAIL:</label>
                            <asp:TextBox ID="USER_EMAILTextBox" runat="server" Text='<%# Bind("USER_EMAIL") %>' CssClass="form-control" />
                        </div>
                        <div class="form-buttons">
                            <asp:LinkButton ID="InsertButton" runat="server" CommandName="Insert" Text="Insert" CssClass="btn btn-success" />
                            <asp:LinkButton ID="InsertCancelButton" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-danger" />
                        </div>
                    </InsertItemTemplate>

                    <ItemTemplate>
                        <asp:LinkButton ID="NewButton" runat="server" CommandName="New" Text="New" CssClass="btn btn-info" />
                    </ItemTemplate>
                </asp:FormView>
            </div>

            <!-- DataSource -->
            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                ProviderName="<%$ ConnectionStrings:ConnectionString.ProviderName %>"
                SelectCommand='SELECT "USER_ID", "USER_NAME", "USER_PHONE", "USER_EMAIL" FROM "User"'
                InsertCommand='INSERT INTO "User" ("USER_ID", "USER_NAME", "USER_PHONE", "USER_EMAIL") VALUES (:USER_ID, :USER_NAME, :USER_PHONE, :USER_EMAIL)'
                UpdateCommand='UPDATE "User" SET "USER_NAME" = :USER_NAME, "USER_PHONE" = :USER_PHONE, "USER_EMAIL" = :USER_EMAIL WHERE "USER_ID" = :USER_ID'
                DeleteCommand='DELETE FROM "User" WHERE "USER_ID" = :USER_ID'>
                <InsertParameters>
                    <asp:Parameter Name="USER_ID" Type="Decimal" />
                    <asp:Parameter Name="USER_NAME" Type="String" />
                    <asp:Parameter Name="USER_PHONE" Type="Decimal" />
                    <asp:Parameter Name="USER_EMAIL" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="USER_NAME" Type="String" />
                    <asp:Parameter Name="USER_PHONE" Type="Decimal" />
                    <asp:Parameter Name="USER_EMAIL" Type="String" />
                    <asp:Parameter Name="USER_ID" Type="Decimal" />
                </UpdateParameters>
                <DeleteParameters>
                    <asp:Parameter Name="USER_ID" Type="Decimal" />
                </DeleteParameters>
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>

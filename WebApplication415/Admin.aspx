<%@ Page Title="Admin Page" Language="C#" MasterPageFile="~/User.Master" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="WebApplication415.Admin" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="StyleSheet1.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1>Admin Page</h1>
    <h3>Users</h3>
    <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="Id" DataSourceID="SqlDataSource1" CssClass="gridview" HeaderStyle-CssClass="gridview-header" RowStyle-CssClass="gridview-row" AlternatingRowStyle-CssClass="gridview-alternating-row" PagerStyle-CssClass="gridview-pager">
<AlternatingRowStyle CssClass="gridview-alternating-row"></AlternatingRowStyle>
        <Columns>
            <asp:CommandField ShowEditButton="True" />
            <asp:BoundField DataField="Id" HeaderText="User ID" InsertVisible="False" ReadOnly="True" SortExpression="Id" ItemStyle-CssClass="centered-column" >
<ItemStyle CssClass="centered-column"></ItemStyle>
            </asp:BoundField>
            <asp:BoundField DataField="UserName" HeaderText="User Name" SortExpression="UserName" />
            <asp:BoundField DataField="PasswordHash" HeaderText="Password (Hashed)" SortExpression="PasswordHash" />
            <asp:BoundField DataField="Role" HeaderText="User Role" SortExpression="Role" />
            <asp:CheckBoxField DataField="Enabled" HeaderText="Enabled" SortExpression="Enabled" />
        </Columns>

<HeaderStyle CssClass="gridview-header"></HeaderStyle>

<PagerStyle CssClass="gridview-pager"></PagerStyle>

<RowStyle CssClass="gridview-row"></RowStyle>
    </asp:GridView>
    <h3>Sales</h3>
    <asp:GridView ID="GridView2" runat="server" AutoGenerateColumns="False" DataKeyNames="SalesId,ItemId" DataSourceID="SqlDataSource2" CssClass="gridview" HeaderStyle-CssClass="gridview-header" RowStyle-CssClass="gridview-row" AlternatingRowStyle-CssClass="gridview-alternating-row" PagerStyle-CssClass="gridview-pager">
<AlternatingRowStyle CssClass="gridview-alternating-row"></AlternatingRowStyle>
        <Columns>
            <asp:BoundField DataField="SalesId" HeaderText="Sales ID" ReadOnly="True" SortExpression="SalesId" ItemStyle-CssClass="centered-column" >
<ItemStyle CssClass="centered-column"></ItemStyle>
            </asp:BoundField>
            <asp:BoundField DataField="ItemId" HeaderText="Item ID" ReadOnly="True" SortExpression="ItemId" ItemStyle-CssClass="centered-column" >
<ItemStyle CssClass="centered-column"></ItemStyle>
            </asp:BoundField>
            <asp:BoundField DataField="Quantity" HeaderText="Quantity" SortExpression="Quantity" />
            <asp:BoundField DataField="SalesDate" HeaderText="Sales Date" SortExpression="SalesDate" />
            <asp:CheckBoxField DataField="Confirmed" HeaderText="Sales Confirmation" SortExpression="Confirmed" />
            <asp:BoundField DataField="UserId" HeaderText="User Id" SortExpression="UserId" />
        </Columns>

<HeaderStyle CssClass="gridview-header"></HeaderStyle>

<PagerStyle CssClass="gridview-pager"></PagerStyle>

<RowStyle CssClass="gridview-row"></RowStyle>
    </asp:GridView>
    <h3>Sales History (For Each User) - Without 6% Tax</h3>
    <asp:GridView ID="GridView3" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource3" CssClass="gridview" HeaderStyle-CssClass="gridview-header" RowStyle-CssClass="gridview-row" AlternatingRowStyle-CssClass="gridview-alternating-row" PagerStyle-CssClass="gridview-pager">
<AlternatingRowStyle CssClass="gridview-alternating-row"></AlternatingRowStyle>
        <Columns>
            <asp:BoundField DataField="UserId" HeaderText="User Id" SortExpression="UserId" />
            <asp:BoundField DataField="TotalSalesAmount" DataFormatString="RM{0:n2}" HeaderText="Total Sales" ReadOnly="True" SortExpression="TotalSalesAmount" />
        </Columns>

<HeaderStyle CssClass="gridview-header"></HeaderStyle>

<PagerStyle CssClass="gridview-pager"></PagerStyle>

<RowStyle CssClass="gridview-row"></RowStyle>
    </asp:GridView>
    <h3>Sales History (Total) - Without 6% Tax</h3>
    <asp:GridView ID="GridView4" runat="server" AutoGenerateColumns="False" DataSourceID="SqlDataSource4" CssClass="gridview" HeaderStyle-CssClass="gridview-header" RowStyle-CssClass="gridview-row" AlternatingRowStyle-CssClass="gridview-alternating-row" PagerStyle-CssClass="gridview-pager">
<AlternatingRowStyle CssClass="gridview-alternating-row"></AlternatingRowStyle>
        <Columns>
            <asp:BoundField DataField="TotalSalesAmount" HeaderText="Total Sales" SortExpression="TotalSalesAmount" DataFormatString="RM{0:n2}" ReadOnly="True" />
        </Columns>

<HeaderStyle CssClass="gridview-header"></HeaderStyle>

<PagerStyle CssClass="gridview-pager"></PagerStyle>

<RowStyle CssClass="gridview-row"></RowStyle>
    </asp:GridView>
    <br />
    <br />
    <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnShop %>" OnSelecting="SqlDataSource2_Selecting" SelectCommand="SELECT * FROM [Sales]">
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource4" runat="server" ConnectionString="<%$ ConnectionStrings:ConnShop %>" SelectCommand="spGetTotalSales" SelectCommandType="StoredProcedure"></asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource3" runat="server" ConnectionString="<%$ ConnectionStrings:ConnShop %>" OnSelecting="SqlDataSource3_Selecting" SelectCommand="spGetTotalSalesByUser" SelectCommandType="StoredProcedure">
    </asp:SqlDataSource>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnShop %>" DeleteCommand="DELETE FROM [UserAccounts] WHERE [Id] = @Id" InsertCommand="INSERT INTO [UserAccounts] ([UserName], [PasswordHash], [Role], [Enabled]) VALUES (@UserName, @PasswordHash, @Role, @Enabled)" SelectCommand="SELECT * FROM [UserAccounts]" UpdateCommand="UPDATE [UserAccounts] SET [UserName] = @UserName, [PasswordHash] = @PasswordHash, [Role] = @Role, [Enabled] = @Enabled WHERE [Id] = @Id">
        <DeleteParameters>
            <asp:Parameter Name="Id" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="UserName" Type="String" />
            <asp:Parameter Name="PasswordHash" Type="String" />
            <asp:Parameter Name="Role" Type="String" />
            <asp:Parameter Name="Enabled" Type="Boolean" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="UserName" Type="String" />
            <asp:Parameter Name="PasswordHash" Type="String" />
            <asp:Parameter Name="Role" Type="String" />
            <asp:Parameter Name="Enabled" Type="Boolean" />
            <asp:Parameter Name="Id" Type="Int32" />
        </UpdateParameters>
    </asp:SqlDataSource>
</asp:Content>

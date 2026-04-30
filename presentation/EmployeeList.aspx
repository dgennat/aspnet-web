<%@ Page Title="" Language="C#" MasterPageFile="~/presentation/default.Master" AutoEventWireup="true" CodeBehind="EmployeeList.aspx.cs" Inherits="WEB460_Week1_GENNAT.presentation.EmployeeList" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="pageImage" runat="server">
    <asp:Image ID="Image1" runat="server" ImageUrl="~/presentation/images/list.png" CssClass="img-fluid" />
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageInformation" runat="server">
    <h2>User Managemnt</h2>
    <p>Edit or delete users</p>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="mainContent" runat="server">
    <asp:SQLDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:BookstoreConnectionString %>" DeleteCommand="DELETE FROM [Employee] WHERE [Id] = @Id" InsertCommand="INSERT INTO [Employee] ([firstName], [lastName], [email], [phone], [securityLevel], [hireDate], [userName], [password]) VALUES (@firstName, @lastName, @email, @phone, @securityLevel, @hireDate, @userName, @password)" SelectCommand="SELECT * FROM [Employee]" UpdateCommand="UPDATE Employee SET firstName = @firstName, lastName = @lastName, email = @email, phone = @phone, securityLevel = @securityLevel, hireDate = @hireDate, userName = @userName, password = pwdencrypt(@password) WHERE (Id = @Id)" OnSelecting="SqlDataSource1_Selecting">
        <DeleteParameters>
            <asp:Parameter Name="Id" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="firstName" Type="String" />
            <asp:Parameter Name="lastName" Type="String" />
            <asp:Parameter Name="email" Type="String" />
            <asp:Parameter Name="phone" Type="String" />
            <asp:Parameter Name="securityLevel" Type="String" />
            <asp:Parameter Name="hireDate" Type="DateTime" />
            <asp:Parameter Name="userName" Type="String" />
            <asp:Parameter Name="password" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="firstName" Type="String" />
            <asp:Parameter Name="lastName" Type="String" />
            <asp:Parameter Name="email" Type="String" />
            <asp:Parameter Name="phone" Type="String" />
            <asp:Parameter Name="securityLevel" Type="String" />
            <asp:Parameter Name="hireDate" Type="DateTime" />
            <asp:Parameter Name="userName" Type="String" />
            <asp:Parameter Name="password" Type="String" />
            <asp:Parameter Name="Id" Type="Int32" />
        </UpdateParameters>
    </asp:SQLDataSource>
    <asp:Label ID="lblStatus" runat="server" CssClass="noerror"></asp:Label>
    <asp:GridView ID="grdEmployees" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" CellPadding="4" DataKeyNames="Id" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None" OnRowUpdating="grdEmployees_RowUpdating" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
        <AlternatingRowStyle BackColor="White" ForeColor="#284775" />
        <Columns>
            <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" ControlStyle-CssClass="commandButton">
<ControlStyle CssClass="commandButton"></ControlStyle>
            </asp:CommandField>
            <asp:BoundField DataField="Id" HeaderText="Id" InsertVisible="False" ReadOnly="True" SortExpression="Id" />
            <asp:TemplateField HeaderText="First Name" SortExpression="firstName">
                <EditItemTemplate>
                    <asp:TextBox ID="txtfirstName" CssClass="mediumTextBox" runat="server" Text='<%# Bind("firstName") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName" ErrorMessage="First Name is required" CssClass="error" /><br /><br />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("firstName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Last Name" SortExpression="lastName">
                <EditItemTemplate>
                    <asp:TextBox ID="txtLastName" CssClass="mediumTextBox" runat="server" Text='<%# Bind("lastName") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="txtLastName" ErrorMessage="Last Name is required" CssClass="error" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("lastName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Email" SortExpression="email">
                <EditItemTemplate>
                    <asp:TextBox ID="txtEmail" CssClass="mediumTextBox" runat="server" Text='<%# Bind("email") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="error" />
                    <asp:RegularExpressionValidator ID="emailValidator" CssClass="error" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid Email Address" ValidationGroup="personnel" ValidationExpression="^\w+@[a-zA-Z_]+?\.[a-zA-Z]{2,3}$" Display="Dynamic"></asp:RegularExpressionValidator>

                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("email") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Phone #" SortExpression="phone">
                <EditItemTemplate>
                    <asp:TextBox ID="txtPhone" CssClass="mediumTextBox" runat="server" Text='<%# Bind("phone") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone is required" CssClass="error" />
                    <asp:RegularExpressionValidator ID="phnValidator" CssClass="error" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone number should be 10 digits" ValidationGroup="personnel" ValidationExpression="^[0-9]{10}$" Display="Dynamic"></asp:RegularExpressionValidator>

                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("phone") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Sec Level" SortExpression="securityLevel">
                <EditItemTemplate>
                    <asp:TextBox ID="radE" CssClass= "smallTextBox" runat="server" Text='<%# Bind("securityLevel") %>'></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvSecurity" runat="server" ControlToValidate="radE" InitialValue="" ErrorMessage="Security Level is required" CssClass="error" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label5" runat="server" Text='<%# Bind("securityLevel") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Hire Date" SortExpression="hireDate">
                <EditItemTemplate>
                    <asp:TextBox ID="txtHireDate" CssClass="mediumTextBox" runat="server" Text='<%# Bind("hireDate") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvHireDate" runat="server" ControlToValidate="txtHireDate" ErrorMessage="Hire Date is required" CssClass="error" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label6" runat="server" Text='<%# Bind("hireDate") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="User Name" SortExpression="userName">
                <EditItemTemplate>
                    <asp:TextBox ID="txtUserName" CssClass="mediumTextBox" runat="server" Text='<%# Bind("userName") %>'></asp:TextBox>
                   <asp:RequiredFieldValidator ID="rfvUserName" runat="server" ControlToValidate="txtUserName" ErrorMessage="User Name is required" CssClass="error" />
                    </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label7" runat="server" Text='<%# Bind("userName") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Password" SortExpression="password">
                <EditItemTemplate>
                    <asp:TextBox ID="txtPassword" CssClass="mediumTextBox" runat="server" Text='<%# Bind("password") %>'></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="error" />
                </EditItemTemplate>
                <ItemTemplate>
                    <asp:Label ID="Label8" runat="server" Text='<%# Bind("password") %>'></asp:Label>
                </ItemTemplate>
            </asp:TemplateField>

        </Columns>
        <EditRowStyle BackColor="#999999" />
        <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
        <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
        <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
        <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
        <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
        <SortedAscendingCellStyle BackColor="#E9E7E2" />
        <SortedAscendingHeaderStyle BackColor="#506C8C" />
        <SortedDescendingCellStyle BackColor="#FFFDF8" />
        <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
    </asp:GridView>
</asp:Content>

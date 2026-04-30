<%@ Page Title=""
    Language="C#"
    MasterPageFile="~/presentation/default.Master"
    AutoEventWireup="true"
    CodeBehind="EmployeeInformationNEW.aspx.cs"
    Inherits="WEB460_Week1_GENNAT.presentation.EmployeeInformationNEW" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server" />

<asp:Content ID="Content2" ContentPlaceHolderID="pageImage" runat="server">
    <asp:Image ID="Image1"
        runat="server"
        ImageUrl="~/presentation/images/smiley.png"
        CssClass="img-fluid" />
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="PageInformation" runat="server">
    <h2>Employee Information</h2>
    <p>Please complete the form and click submit</p>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="mainContent" runat="server">

    <asp:Label Text="User Name" runat="server" />
    <asp:TextBox ID="txtUserName" runat="server" />
    <asp:RequiredFieldValidator ID="rfvUserName" runat="server" ControlToValidate="txtUserName" ErrorMessage="User Name is required" CssClass="error" />
    <br /><br />

    <asp:Label Text="Password" runat="server" />
    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" />
    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required" CssClass="error" />
    <br />

    <asp:Label ID="lblPasswordError" runat="server" CssClass="error" Visible="false" />
    <br /><br />

    <asp:Label Text="First Name" runat="server" />
    <asp:TextBox ID="txtFirstName" runat="server" />
    <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName" ErrorMessage="First Name is required" CssClass="error" />
    <br /><br />

    <asp:Label Text="Last Name" runat="server" />
    <asp:TextBox ID="txtLastName" runat="server" />
    <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="txtLastName" ErrorMessage="Last Name is required" CssClass="error" />
    <br /><br />

    <asp:Label Text="Email" runat="server" />
    <asp:TextBox ID="txtEmail" runat="server" />
    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="error" /> 
    <asp:RegularExpressionValidator ID="emailValidator" CssClass="error" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid Email Address" ValidationGroup="personnel" ValidationExpression="^\w+@[a-zA-Z_]+?\.[a-zA-Z]{2,3}$" Display="Dynamic"></asp:RegularExpressionValidator>


    <asp:Label Text="Phone" runat="server" />
    <asp:TextBox ID="txtPhone" runat="server" />
    <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone is required" CssClass="error" />
    <asp:RegularExpressionValidator ID="phnValidator" CssClass="error" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone number should be 10 digits" ValidationGroup="personnel" ValidationExpression="^[0-9]{10}$" Display="Dynamic"></asp:RegularExpressionValidator>

    <asp:Label Text="Hire Date" runat="server" />
    <asp:TextBox ID="txtHireDate" runat="server" TextMode="Date" />
    <asp:RequiredFieldValidator ID="rfvHireDate" runat="server" ControlToValidate="txtHireDate" ErrorMessage="Hire Date is required" CssClass="error" />
    <br /><br />

    <asp:Label Text="Security Level" runat="server" />
    <asp:RadioButtonList ID="radE" runat="server">
        <asp:ListItem Text="Administrators" Value="A" />
        <asp:ListItem Text="Employees" Value="B" />
    </asp:RadioButtonList>
    <asp:RequiredFieldValidator ID="rfvSecurity" runat="server" ControlToValidate="radE" InitialValue="" ErrorMessage="Security Level is required" CssClass="error" />
    <br /><br />

    <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
    <br /><br />

    <asp:Label ID="lblStatus" runat="server" />

</asp:Content>
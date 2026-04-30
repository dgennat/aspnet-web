<%@ Page Title="" Language="C#" MasterPageFile="~/presentation/default.Master" AutoEventWireup="true" CodeBehind="CheckOut.aspx.cs" Inherits="WEB460_Week1_GENNAT.presentation.CheckOut" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="pageImage" runat="server">
    <asp:Image ID="Image1" runat="server" ImageUrl="~/presentation/images/shopping.png" CssClass="img-fluid" />
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="PageInformation" runat="server">
    <h2>Order Information</h2>
    <p>Please complete the form and click submit</p>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="mainContent" runat="server">
                <div class="row">
                <div class="col-2">
                    <asp:Label ID="Label1" runat="server" Text="First Name"></asp:Label>
                </div>
                <div class="col-8">
                    <asp:TextBox ID="txtFirstName" runat="server" Columns="50" ValidationGroup="person"></asp:TextBox>
                     <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" ControlToValidate="txtFirstName" ErrorMessage="First Name is required" CssClass="error" ValidationGroup="person"/>
                </div>
            </div>

            <div class="row">
                <div class="col-2">
                    <asp:Label ID="Label2" runat="server" Text="Last Name"></asp:Label>
                </div>
                <div class="col-8">
                    <asp:TextBox ID="txtLastName" runat="server" Columns="50" ValidationGroup="person"></asp:TextBox>
                     <asp:RequiredFieldValidator ID="rfvLastName" runat="server" ControlToValidate="txtLastName" ErrorMessage="Last Name is required" CssClass="error" ValidationGroup="person"/>
                </div>
            </div>

            <div class="row">
                <div class="col-2">
                    <asp:Label ID="Label3" runat="server" Text="Address Line 1"></asp:Label>
                </div>
                <div class="col-8">
                    <asp:TextBox ID="txtLine1" runat="server" Columns="50" ValidationGroup="person"></asp:TextBox>
                     <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ControlToValidate="txtLine1" ErrorMessage="Address is required" CssClass="error" ValidationGroup="person"/>
                </div>
            </div>

            <div class="row">
                <div class="col-2">
                    <asp:Label ID="Label4" runat="server" Text="Address Line 2"></asp:Label>
                </div>
                <div class="col-8">
                    <asp:TextBox ID="txtLine2" runat="server" Columns="50" ValidationGroup="person"></asp:TextBox>
                </div>
            </div>

            <div class="row">
                <div class="col-2">
                    <asp:Label ID="Label5" runat="server" Text="City"></asp:Label>
                </div>
                <div class="col-4">
                    <asp:TextBox ID="txtCity" runat="server" Columns="25" ValidationGroup="person"></asp:TextBox>
                     <asp:RequiredFieldValidator ID="rfvCity" runat="server" ControlToValidate="txtCity" ErrorMessage="City is required" CssClass="error" ValidationGroup="person"/>
                </div>
            </div>

            <div class="row">
                <div class="col-2">
                    <asp:Label ID="Label6" runat="server" Text="State"></asp:Label>
                </div>
                <div class="col-4">
                    <asp:TextBox ID="txtState" runat="server" Columns="25" ValidationGroup="person"></asp:TextBox>
                     <asp:RequiredFieldValidator ID="rfvState" runat="server" ControlToValidate="txtState" ErrorMessage="State is required" CssClass="error" ValidationGroup="person"/>
                </div>
            </div>

        
        
                <div class="row">
                    <div class="col-2">
                        <asp:Label ID="Label7" runat="server" Text="Phone #"></asp:Label>
                    </div>
                    <div class="col-4">
                        <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone is required" CssClass="error" ValidationGroup="person"/>
                        <asp:RegularExpressionValidator ID="phnValidator" CssClass="error" runat="server" ControlToValidate="txtPhone" ErrorMessage="Phone number should be 10 digits" ValidationGroup="personnel" ValidationExpression="^[0-9]{10}$" Display="Dynamic"></asp:RegularExpressionValidator>

                    </div>
                </div>

            <div class="row">
                <div class="col-2">
                    <asp:Label ID="Label8" runat="server" Text="Email"></asp:Label>
                </div>
                <div class="col-4">
                    <asp:TextBox ID="txtEmail" runat="server" Columns="25" ValidationGroup="person"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required" CssClass="error" ValidationGroup="person"/>
                    <asp:RegularExpressionValidator ID="emailValidator" CssClass="error" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid Email Address" ValidationGroup="personnel" ValidationExpression="^\w+@[a-zA-Z_]+?\.[a-zA-Z]{2,3}$" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>
            </div>

            <div class="row">
    <div class="col-2">
        <asp:Label ID="Label9" runat="server" Text="Credit Card"></asp:Label>
    </div>

    <div class="col-4">
        <asp:RadioButtonList ID="radCreditCard" runat="server">
            <asp:ListItem>Visa</asp:ListItem>
            <asp:ListItem>Discover</asp:ListItem>
            <asp:ListItem>Master Card</asp:ListItem>
            <asp:ListItem>American Express</asp:ListItem>
        </asp:RadioButtonList>
    </div>
    <div class="col-2">
        <asp:Label ID="Label10" runat="server" Text="Credit Card Number"></asp:Label>
    </div>
    <div class="col-4">
            <asp:TextBox ID="txtCardNumber" runat="server" Columns="25"></asp:TextBox>
        <asp:RequiredFieldValidator ID="rfvCardType" runat="server" ControlToValidate="radCreditCard" InitialValue="" ErrorMessage="Select a credit card type" CssClass="error" ValidationGroup="person" />
    </div>
  </div>
    <div class="row">
    <div class="col-md-4" style="text-align: left">
        <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" ValidationGroup="person"/>
        <asp:Button ID="btnClear" runat="server" Text="Cancel"  OnClick="btnClear_Click" CausesValidation="false"/>
       
    </div>
</div>
</asp:Content>

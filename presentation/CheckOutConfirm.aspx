<%@ Page Title="" Language="C#" MasterPageFile="~/presentation/default.Master" AutoEventWireup="true" CodeBehind="CheckOutConfirm.aspx.cs" Inherits="WEB460_Week1_GENNAT.presentation.CheckOutConfirm" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="pageImage" runat="server">
    <asp:Image ID="Image1" runat="server" ImageUrl="~/presentation/images/shopping.png" CssClass="img-fluid" />
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="PageInformation" runat="server">
    <h2>Order Confirm Information</h2>
<p>To confirm order, please click submit</p>
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="mainContent" runat="server">
            <div class ="row">
            <div class="col-2">
                <asp:Label ID="Label1" runat="server" Text="Customer Name"></asp:Label>
             </div>
            <div class="col-8">
                <asp:Label ID="lblName" runat="server"></asp:Label>
            </div>
        </div>
            
    <div class ="row">
        <div class="col-2">
            <asp:Label ID="Label2" runat="server" Text="Email"></asp:Label>
         </div>
        <div class="col-8">
            <asp:Label ID="lblEmail" runat="server" Text=""></asp:Label>
        </div>
    </div>

    <div class ="row">
        <div class="col-2">
            <asp:Label ID="Label3" runat="server" Text="Phone"></asp:Label>
         </div>
        <div class="col-8">
            <asp:Label ID="lblPhone" runat="server" Text=""></asp:Label>
        </div>
    </div>

        <div class ="row">
    <div class="col-2">
        <asp:Label ID="Label4" runat="server" Text="Address"></asp:Label>
     </div>
    <div class="col-8">
        <asp:Label ID="txtAddress" runat="server" TextMode="MultiLine"></asp:Label>
    </div>
</div>

    <div class ="row">
    <div class="col-2">
        <asp:Label ID="Label5" runat="server" Text="Credit Card"></asp:Label>
     </div>
    <div class="col-8">
        <asp:Label ID="lblCreditCard" runat="server" Text=""></asp:Label>
    </div>
</div>

    <div class ="row">
    <div class="col-2">
        <asp:Label ID="Label6" runat="server" Text="Status"></asp:Label>
     </div>
    <div class="col-8">
        <asp:Label ID="lblStatus" runat="server" Text=""></asp:Label>
    </div>
</div>
        <div class="row">
            <div class="col-10">
                <asp:Button ID="btnSubmit" runat="server" Text="Submit Order" OnClick="btnSubmit_Click" />
            </div>
        </div>
</asp:Content>

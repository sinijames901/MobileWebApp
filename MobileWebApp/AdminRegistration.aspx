<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AdminRegistration.aspx.cs" Inherits="MobileWebApp.AdminRegistration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


      <div class="container-fluid py-5">
        <div class="container">

            <div class="row justify-content-center">

                <div class="col-lg-6 col-md-8">

                    <div class="bg-light rounded shadow p-5">

                        <!-- Heading -->
                        <div class="text-center mb-5">
                            <h2 class="fw-bold">Admin Registration</h2>

                           <%-- <p class="text-muted">
                                Create your administrator account
                            </p>--%>
                        </div>

                        <!-- Name -->
                        <div class="mb-4">

                            <asp:Label ID="Label1"
                                runat="server"
                                Text="Name"
                                CssClass="form-label fw-bold">
                            </asp:Label>

                            <asp:TextBox ID="txtName"
                                runat="server"
                                CssClass="form-control py-3"
                                placeholder="Enter name">
                            </asp:TextBox>

                        </div>

                        <!-- Email -->
                        <div class="mb-4">

                            <asp:Label ID="Label2"
                                runat="server"
                                Text="Email Address"
                                CssClass="form-label fw-bold">
                            </asp:Label>

                            <asp:TextBox ID="txtEmail"
                                runat="server"
                                TextMode="Email"
                                CssClass="form-control py-3"
                                placeholder="Enter email address">
                            </asp:TextBox>

                        </div>


                         <!-- Username -->
                        <div class="mb-4">
                            <asp:Label ID="Label3"
                                runat="server"
                                Text="Username"
                                CssClass="form-label fw-bold">
                            </asp:Label>

                            <asp:TextBox ID="TextBox1"
                                runat="server"
                                CssClass="form-control py-3"
                                placeholder="Enter your username">
                            </asp:TextBox>
                        </div>

                        <!-- Password -->
                        <div class="mb-4">
                            <asp:Label ID="Label4"
                                runat="server"
                                Text="Password"
                                CssClass="form-label fw-bold">
                            </asp:Label>

                            <asp:TextBox ID="TextBox2"
                                runat="server"
                                TextMode="Password"
                                CssClass="form-control py-3"
                                placeholder="Enter your password">
                            </asp:TextBox>
                        </div>


                        <!-- Register Button -->
                        <div class="d-grid mt-4">

                            <asp:Button ID="btnRegister"
                                runat="server"
                                Text="CREATE ADMIN ACCOUNT"
                                CssClass="btn btn-primary py-3 fw-bold" OnClick="btnRegister_Click">
                            </asp:Button>

                        </div>

                    </div>

                </div>

            </div>

        </div>
    </div>


</asp:Content>

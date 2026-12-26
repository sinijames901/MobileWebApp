<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="MobileWebApp.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container-fluid py-5">
        <div class="container py-5">

            <div class="row justify-content-center">

                <div class="col-lg-5 col-md-7">

                    <div class="bg-light rounded p-5 shadow">

                        <!-- Login Heading -->
                        <div class="text-center mb-4">
                            <h2 class="display-6 fw-bold">Welcome Back!</h2>
                            <p class="text-muted">
                                Login to your account
                            </p>
                        </div>

                        <!-- Username -->
                        <div class="mb-4">
                            <asp:Label ID="Label1"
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
                            <asp:Label ID="Label2"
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

                        <!-- Remember / Forgot -->
                        <div class="d-flex justify-content-between mb-4">

                            <div>
                                <asp:CheckBox ID="CheckBox1"
                                    runat="server"
                                    Text=" Remember me" />
                            </div>

                            <a href="#" class="text-primary">
                                Forgot Password?
                            </a>

                        </div>

                        <!-- Login Button -->
                        <div class="d-grid">
                            <asp:Button ID="Button1"
                                runat="server"
                                Text="LOGIN"
                                CssClass="btn btn-primary py-3 fw-bold" OnClick="Button1_Click">
                            </asp:Button>
                        </div>

                        <!-- Register -->
                        <div class="text-center mt-4">
                            <span class="text-muted">
                                Don't have an account?
                            </span>

                            <a href="UserRegister.aspx" class="text-primary fw-bold">
                                Register
                            </a>
                        </div>

                    </div>

                </div>

            </div>

        </div>
    </div>
</asp:Content>

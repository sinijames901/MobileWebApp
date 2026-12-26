<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="UserRegister.aspx.cs" Inherits="MobileWebApp.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">



      <div class="container-fluid py-5">
        <div class="container">

            <div class="row justify-content-center">

                <div class="col-lg-7 col-md-9">

                    <div class="bg-light rounded shadow p-5">

                        <!-- Heading -->
                        <div class="text-center mb-5">
                            <h2 class="fw-bold">Create Your Account</h2>
                           <%-- <p class="text-muted mb-0">
                                Please enter your details to register
                            </p>--%>
                        </div>

                        <div class="row">

                            <!-- User Name -->
                            <div class="col-md-6 mb-4">
                                <asp:Label ID="Label1"
                                    runat="server"
                                    Text="Name"
                                    CssClass="form-label fw-bold">
                                </asp:Label>

                                <asp:TextBox ID="txtUserName"
                                    runat="server"
                                    CssClass="form-control py-2"
                                    placeholder="Enter name">
                                </asp:TextBox>
                            </div>

                            <!-- Age -->
                            <div class="col-md-6 mb-4">
                                <asp:Label ID="Label2"
                                    runat="server"
                                    Text="Age"
                                    CssClass="form-label fw-bold">
                                </asp:Label>

                                <asp:TextBox ID="txtAge"
                                    runat="server"
                                    TextMode="Number"
                                    CssClass="form-control py-2"
                                    placeholder="Enter age">
                                </asp:TextBox>
                            </div>

                            <!-- Email -->
                            <div class="col-md-6 mb-4">
                                <asp:Label ID="Label3"
                                    runat="server"
                                    Text="Email"
                                    CssClass="form-label fw-bold">
                                </asp:Label>

                                <asp:TextBox ID="txtEmail"
                                    runat="server"
                                    TextMode="Email"
                                    CssClass="form-control py-2"
                                    placeholder="Enter email address">
                                </asp:TextBox>
                            </div>

                            <!-- Phone -->
                            <div class="col-md-6 mb-4">
                                <asp:Label ID="Label4"
                                    runat="server"
                                    Text="Phone"
                                    CssClass="form-label fw-bold">
                                </asp:Label>

                                <asp:TextBox ID="txtPhone"
                                    runat="server"
                                    CssClass="form-control py-2"
                                    placeholder="Enter phone number">
                                </asp:TextBox>
                            </div>

                            <!-- Address -->
                            <div class="col-12 mb-4">
                                <asp:Label ID="Label5"
                                    runat="server"
                                    Text="Address"
                                    CssClass="form-label fw-bold">
                                </asp:Label>

                                <asp:TextBox ID="txtAddress"
                                    runat="server"
                                    TextMode="MultiLine"
                                    Rows="3"
                                    CssClass="form-control"
                                    placeholder="Enter your address">
                                </asp:TextBox>
                            </div>

                            
                         <!-- Username -->
                        <div class="mb-4">
                            <asp:Label ID="Label6"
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
                            <asp:Label ID="Label7"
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




                            <!-- Pincode -->
                          <%--  <div class="col-md-6 mb-4">
                                <asp:Label ID="Label6"
                                    runat="server"
                                    Text="Pincode"
                                    CssClass="form-label fw-bold">
                                </asp:Label>

                                <asp:TextBox ID="txtPincode"
                                    runat="server"
                                    CssClass="form-control py-2"
                                    placeholder="Optional">
                                </asp:TextBox>

                                <small class="text-muted">
                                    Optional
                                </small>
                            </div>--%>

                        </div>

                        <!-- Register Button -->
                        <div class="d-grid mt-3">
                            <asp:Button ID="btnRegister"
                                runat="server"
                                Text="CREATE ACCOUNT"
                                CssClass="btn btn-primary py-3 fw-bold" OnClick="btnRegister_Click">
                            </asp:Button>
                        </div>

                        <!-- Login Link -->
                        <div class="text-center mt-4">
                            <span class="text-muted">
                                Already have an account?
                            </span>

                            <a href="Login.aspx"
                               class="text-primary fw-bold">
                                Login
                            </a>
                        </div>

                    </div>

                </div>

            </div>

        </div>
    </div>




</asp:Content>

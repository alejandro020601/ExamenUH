<%@ Page Title="Iniciar sesion" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Banco.CapaPresentacion.Login" %>
<asp:Content ID="ContenidoLogin" ContentPlaceHolderID="MainContent" runat="server">
    <div class="login-page">
        <div class="login-card">
            <div class="brand-mark">E</div>
            <h1>Bienvenido de nuevo</h1>
            <p class="login-subtitle">Inicia sesion en tu espacio de examenes</p>

            <div class="form-group">
                <label for="txtCorreo">Correo electronico</label>
                <asp:TextBox ID="txtCorreo" runat="server" CssClass="input" MaxLength="120" />
            </div>
            <div class="form-group">
                <label for="txtClave">Contrasena</label>
                <asp:TextBox ID="txtClave" runat="server" CssClass="input" TextMode="Password" />
            </div>
            <asp:Label ID="lblMensaje" runat="server" CssClass="message message-error" />
            <asp:Button ID="btnIngresar" runat="server" Text="Iniciar sesion" CssClass="button" OnClick="btnIngresar_Click" />

            <div class="demo-note">
                <strong>Usuarios de prueba</strong><br />
                Administrador: admin@examen.local / Admin123!<br />
                Estudiante: alumno@examen.local / Alumno123!
            </div>
        </div>
    </div>
</asp:Content>
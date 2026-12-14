<%@ Page Title="Inicio" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Inicio.aspx.cs" Inherits="Banco.CapaPresentacion.Inicio" %>
<asp:Content ID="ContenidoInicio" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="page-heading"><asp:Label ID="lblBienvenida" runat="server" /></h1>
    <p class="page-subtitle">Desde aqui puedes comenzar un examen o revisar tus resultados.</p>

    <asp:PlaceHolder ID="phEstudiante" runat="server">
        <div class="grid-two">
            <div class="panel">
                <div class="stat"><strong>Examen</strong><span>20 preguntas disponibles en el banco. Cada intento utiliza una variante aleatoria de 10 preguntas.</span></div>
                <div class="action-row">
                    <asp:Button ID="btnComenzar" runat="server" CssClass="button" Text="Comenzar examen" OnClick="btnComenzar_Click" />
                </div>
                <asp:Label ID="lblMensaje" runat="server" CssClass="message" />
            </div>
            <div class="panel">
                <h2>Mis resultados</h2>
                <p class="muted">Consulta tus intentos anteriores, notas y respuestas incorrectas.</p>
                <div class="action-row"><a class="button button-secondary" href="Historial.aspx">Ver historial</a></div>
            </div>
        </div>
    </asp:PlaceHolder>

    <asp:PlaceHolder ID="phAdministrador" runat="server" Visible="false">
        <div class="panel">
            <h2>Administracion de la plataforma</h2>
            <p class="muted">Administra los catalogos, usuarios y banco de preguntas. Tambien puedes consultar el historial de todos los intentos.</p>
            <div class="grid-two">
                <div>
                    <h3>Catalogos</h3>
                    <p><a href="Admin/Roles.aspx">Roles</a></p>
                    <p><a href="Admin/Tipos.aspx">Tipos de persona</a></p>
                    <p><a href="Admin/Personas.aspx">Personas</a></p>
                </div>
                <div>
                    <h3>Accesos y preguntas</h3>
                    <p><a href="Admin/Usuarios.aspx">Usuarios</a></p>
                    <p><a href="Admin/Preguntas.aspx">Preguntas y respuestas</a></p>
                    <p><a href="Historial.aspx">Historial de intentos</a></p>
                </div>
            </div>
        </div>
    </asp:PlaceHolder>
</asp:Content>

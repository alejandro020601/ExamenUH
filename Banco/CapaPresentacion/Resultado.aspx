<%@ Page Title="Resultado" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Resultado.aspx.cs" Inherits="Banco.CapaPresentacion.Resultado" %>
<asp:Content ID="ContenidoResultado" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="page-heading">Resultado del examen</h1>
    <p class="page-subtitle">Resumen del intento y revision de las respuestas.</p>
    <asp:Label ID="lblMensaje" runat="server" CssClass="message message-error" />
    <asp:PlaceHolder ID="phResultado" runat="server" Visible="false">
        <div class="panel">
            <div class="grid-two">
                <div class="stat">
                    <span>Nota final</span>
                    <asp:Label ID="lblNota" runat="server" CssClass="result-grade" />
                    <asp:Label ID="lblEstado" runat="server" />
                </div>
                <div class="stat">
                    <span>Resumen</span>
                    <strong><asp:Label ID="lblCorrectas" runat="server" /> correctas</strong>
                    <span><asp:Label ID="lblIncorrectas" runat="server" /> incorrectas</span>
                    <span>Variante: <asp:Label ID="lblVariante" runat="server" /></span>
                    <span>Estudiante: <asp:Label ID="lblNombre" runat="server" /></span>
                </div>
            </div>
        </div>
        <div class="panel">
            <h2>Revision de respuestas</h2>
            <asp:GridView ID="gvDetalle" runat="server" AutoGenerateColumns="false" CssClass="data-grid" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="Orden" HeaderText="#" />
                    <asp:BoundField DataField="Descripcion" HeaderText="Pregunta" />
                    <asp:BoundField DataField="RespuestaSeleccionada" HeaderText="Tu respuesta" />
                    <asp:BoundField DataField="TextoRespuestaCorrecta" HeaderText="Respuesta correcta" />
                    <asp:BoundField DataField="Resultado" HeaderText="Resultado" />
                </Columns>
            </asp:GridView>
        </div>
    </asp:PlaceHolder>
    <div class="action-row"><a class="button button-secondary" href="Historial.aspx">Ir al historial</a><a class="button" href="Inicio.aspx">Volver al inicio</a></div>
</asp:Content>

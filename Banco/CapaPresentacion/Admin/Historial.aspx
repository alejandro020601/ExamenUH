<%@ Page Title="Historial" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Historial.aspx.cs" Inherits="Banco.CapaPresentacion.Historial" %>
<asp:Content ID="ContenidoHistorial" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="page-heading">Historial de intentos</h1>
    <p class="page-subtitle"><asp:Label ID="lblDescripcion" runat="server" /></p>
    <div class="panel">
        <asp:Label ID="lblMensaje" runat="server" CssClass="message message-error" />
        <asp:GridView ID="gvHistorial" runat="server" AutoGenerateColumns="false" CssClass="data-grid" GridLines="None" EmptyDataText="Todavia no hay intentos registrados.">
            <Columns>
                <asp:BoundField DataField="IdIntento" HeaderText="Intento" />
                <asp:BoundField DataField="Nombre" HeaderText="Estudiante" />
                <asp:BoundField DataField="FechaInicio" HeaderText="Fecha" DataFormatString="{0:dd/MM/yyyy HH:mm}" />
                <asp:BoundField DataField="Nota" HeaderText="Nota" DataFormatString="{0:0.00}" />
                <asp:BoundField DataField="Estado" HeaderText="Estado" />
                <asp:BoundField DataField="Variante" HeaderText="Variante" />
                <asp:HyperLinkField Text="Ver detalle" DataNavigateUrlFields="IdIntento" DataNavigateUrlFormatString="Resultado.aspx?id={0}" HeaderText="Resultado" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>

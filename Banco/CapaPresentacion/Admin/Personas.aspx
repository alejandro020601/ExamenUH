<%@ Page Title="Personas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Personas.aspx.cs" Inherits="Banco.CapaPresentacion.Admin.Personas" %>
<asp:Content ID="ContenidoPersonas" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="page-heading">Personas</h1>
    <p class="page-subtitle">Registra personas y asigna el tipo correspondiente.</p>
    <div class="panel">
        <h2>Datos de la persona</h2>
        <asp:HiddenField ID="hfIdPersona" runat="server" Value="0" />
        <div class="form-grid">
            <div class="form-group"><label>Nombre completo</label><asp:TextBox ID="txtNombre" runat="server" CssClass="input" MaxLength="100" /></div>
            <div class="form-group"><label>Tipo</label><asp:DropDownList ID="ddlTipo" runat="server" CssClass="select" /></div>
        </div>
        <div class="action-row"><asp:Button ID="btnGuardar" runat="server" Text="Guardar persona" CssClass="button" OnClick="btnGuardar_Click" /><asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="button button-secondary" OnClick="btnLimpiar_Click" CausesValidation="false" /></div>
        <asp:Label ID="lblMensaje" runat="server" CssClass="message" />
    </div>
    <div class="panel">
        <h2>Personas registradas</h2>
        <asp:GridView ID="gvPersonas" runat="server" AutoGenerateColumns="false" DataKeyNames="IdPersona,IdTipo" CssClass="data-grid" GridLines="None" OnSelectedIndexChanged="gvPersonas_SelectedIndexChanged" OnRowDeleting="gvPersonas_RowDeleting" EmptyDataText="No hay personas registradas.">
            <Columns><asp:BoundField DataField="IdPersona" HeaderText="Codigo" /><asp:BoundField DataField="Nombre" HeaderText="Nombre" /><asp:BoundField DataField="Tipo" HeaderText="Tipo" /><asp:CommandField ShowSelectButton="true" SelectText="Editar" ShowDeleteButton="true" DeleteText="Eliminar" /></Columns>
        </asp:GridView>
    </div>
</asp:Content>

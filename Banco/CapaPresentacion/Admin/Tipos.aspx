<%@ Page Title="Tipos" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Tipos.aspx.cs" Inherits="Banco.CapaPresentacion.Admin.Tipos" %>
<asp:Content ID="ContenidoTipos" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="page-heading">Tipos de persona</h1>
    <p class="page-subtitle">Clasifica las personas registradas en el sistema.</p>
    <div class="panel">
        <h2>Datos del tipo</h2>
        <asp:HiddenField ID="hfIdTipo" runat="server" Value="0" />
        <div class="form-grid"><div class="form-group"><label>Descripcion</label><asp:TextBox ID="txtDescripcion" runat="server" CssClass="input" MaxLength="30" /></div></div>
        <div class="action-row"><asp:Button ID="btnGuardar" runat="server" Text="Guardar tipo" CssClass="button" OnClick="btnGuardar_Click" /><asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="button button-secondary" OnClick="btnLimpiar_Click" CausesValidation="false" /></div>
        <asp:Label ID="lblMensaje" runat="server" CssClass="message" />
    </div>
    <div class="panel">
        <h2>Tipos registrados</h2>
        <asp:GridView ID="gvTipos" runat="server" AutoGenerateColumns="false" DataKeyNames="IdTipo" CssClass="data-grid" GridLines="None" OnSelectedIndexChanged="gvTipos_SelectedIndexChanged" OnRowDeleting="gvTipos_RowDeleting" EmptyDataText="No hay tipos registrados.">
            <Columns><asp:BoundField DataField="IdTipo" HeaderText="Codigo" /><asp:BoundField DataField="Descripcion" HeaderText="Descripcion" /><asp:CommandField ShowSelectButton="true" SelectText="Editar" ShowDeleteButton="true" DeleteText="Eliminar" /></Columns>
        </asp:GridView>
    </div>
</asp:Content>

<%@ Page Title="Roles" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Roles.aspx.cs" Inherits="Banco.CapaPresentacion.Admin.Roles" %>
<asp:Content ID="ContenidoRoles" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="page-heading">Roles</h1>
    <p class="page-subtitle">Administra los roles que determinan los permisos dentro de la plataforma.</p>
    <div class="panel">
        <h2>Datos del rol</h2>
        <asp:HiddenField ID="hfIdRol" runat="server" Value="0" />
        <div class="form-grid">
            <div class="form-group"><label>Descripcion</label><asp:TextBox ID="txtDescripcion" runat="server" CssClass="input" MaxLength="50" /></div>
        </div>
        <div class="action-row">
            <asp:Button ID="btnGuardar" runat="server" Text="Guardar rol" CssClass="button" OnClick="btnGuardar_Click" />
            <asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="button button-secondary" OnClick="btnLimpiar_Click" CausesValidation="false" />
        </div>
        <asp:Label ID="lblMensaje" runat="server" CssClass="message" />
    </div>
    <div class="panel">
        <h2>Roles registrados</h2>
        <asp:GridView ID="gvRoles" runat="server" AutoGenerateColumns="false" DataKeyNames="IdRol" CssClass="data-grid" GridLines="None" OnSelectedIndexChanged="gvRoles_SelectedIndexChanged" OnRowDeleting="gvRoles_RowDeleting" EmptyDataText="No hay roles registrados.">
            <Columns>
                <asp:BoundField DataField="IdRol" HeaderText="Codigo" />
                <asp:BoundField DataField="Descripcion" HeaderText="Descripcion" />
                <asp:CommandField ShowSelectButton="true" SelectText="Editar" ShowDeleteButton="true" DeleteText="Eliminar" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>

<%@ Page Title="Preguntas" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Preguntas.aspx.cs" Inherits="Banco.CapaPresentacion.Admin.Preguntas" %>
<asp:Content ID="ContenidoPreguntas" ContentPlaceHolderID="MainContent" runat="server">
    <h1 class="page-heading">Preguntas y respuestas</h1>
    <p class="page-subtitle">Cada pregunta y sus opciones se administran desde esta misma pantalla.</p>
    <div class="panel">
        <h2>Datos de la pregunta</h2>
        <asp:HiddenField ID="hfIdPregunta" runat="server" Value="0" />
        <div class="form-group"><label>Enunciado</label><asp:TextBox ID="txtPregunta" runat="server" CssClass="input" TextMode="MultiLine" MaxLength="300" /></div>
        <div class="form-group">
            <label>Respuestas (escriba una respuesta por linea)</label>
            <asp:TextBox ID="txtRespuestas" runat="server" CssClass="input" TextMode="MultiLine" Rows="8" />
        </div>
        <div class="form-group">
            <label>Numero de la respuesta correcta</label>
            <asp:TextBox ID="txtNumeroCorrecta" runat="server" CssClass="input" TextMode="Number" />
        </div>
        <div class="form-group"><asp:CheckBox ID="chkActiva" runat="server" Text="Pregunta activa para nuevos examenes" Checked="true" /></div>
        <div class="action-row"><asp:Button ID="btnGuardar" runat="server" Text="Guardar pregunta y respuestas" CssClass="button" OnClick="btnGuardar_Click" /><asp:Button ID="btnLimpiar" runat="server" Text="Limpiar" CssClass="button button-secondary" OnClick="btnLimpiar_Click" CausesValidation="false" /></div>
        <asp:Label ID="lblMensaje" runat="server" CssClass="message" />
    </div>
    <div class="panel">
        <h2>Banco de preguntas</h2>
        <asp:GridView ID="gvPreguntas" runat="server" AutoGenerateColumns="false" DataKeyNames="IdPregunta,Activa" CssClass="data-grid" GridLines="None" OnSelectedIndexChanged="gvPreguntas_SelectedIndexChanged" OnRowDeleting="gvPreguntas_RowDeleting" EmptyDataText="No hay preguntas registradas.">
            <Columns>
                <asp:BoundField DataField="IdPregunta" HeaderText="Codigo" />
                <asp:BoundField DataField="Descripcion" HeaderText="Pregunta" />
                <asp:BoundField DataField="Activa" HeaderText="Activa" />
                <asp:CommandField ShowSelectButton="true" SelectText="Editar" ShowDeleteButton="true" DeleteText="Eliminar" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>

unit frelfopr;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.StdCtrls,
  Vcl.Grids,
  Vcl.DBGrids,
  Data.DB,
  uModuloDados,
  uRelacionamentoService,
  Vcl.DBCtrls,
  Vcl.ExtCtrls;

  type
  TF_REL_FOPR = class(TForm)
    DBGrid1: TDBGrid;
    BtnIncluir: TButton;
    BtnExcluir: TButton;
    DataSource1: TDataSource;
    Panel1: TPanel;
    cbFornecedor: TDBLookupComboBox;
    cbProdutos: TDBLookupComboBox;
    Label1: TLabel;
    Label2: TLabel;
    procedure BtnExcluirClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BtnIncluirClick(Sender: TObject);
  private
    procedure AtualizarGrid;
    procedure ConfigurarGrid;
    procedure InicializarCombos;
  public
  end;

var
  F_REL_FOPR: TF_REL_FOPR;

implementation

{$R *.DFM}

procedure TF_REL_FOPR.FormShow(Sender: TObject);
begin

  DataSource1.DataSet := dmDados.qryRelacionamento;
  DBGrid1.DataSource := DataSource1;


  cbFornecedor.DataField := '';
  cbFornecedor.DataSource := nil;
  cbProdutos.DataField := '';
  cbProdutos.DataSource := nil;

  InicializarCombos;
  AtualizarGrid;
end;

procedure TF_REL_FOPR.InicializarCombos;
var
  LService: TRelacionamentoService;
begin
  LService := TRelacionamentoService.Create;
  try
    LService.CarregarListasAuxiliares(dmDados.qryFornecedores, dmDados.qryProdutos);

   cbFornecedor.ListSource := dmDados.dsFornecedores;
   cbFornecedor.KeyField   := 'COD_FOR';
   cbFornecedor.ListField  := 'COD_FOR';

    cbProdutos.ListSource := dmDados.dsProdutos;
    cbProdutos.KeyField   := 'COD_PRO';
    cbProdutos.ListField  := 'COD_PRO';
  finally
    LService.Free;
  end;
end;

procedure TF_REL_FOPR.BtnIncluirClick(Sender: TObject);
var
  LService: TRelacionamentoService;
begin
  if (cbFornecedor.KeyValue = Null) or
    (cbProdutos.KeyValue = Null) then
  begin
    ShowMessage('Selecione Fornecedor e Produto.');
    Exit;
  end;

  LService := TRelacionamentoService.Create;
  try
    LService.VincularProduto(cbFornecedor.KeyValue,
      cbProdutos.KeyValue);
    AtualizarGrid;
  finally
    LService.Free;
  end;
end;

procedure TF_REL_FOPR.AtualizarGrid;
var
  LService: TRelacionamentoService;
begin
  LService := TRelacionamentoService.Create;
  try
    LService.ListarTudo(dmDados.qryRelacionamento);
    ConfigurarGrid;
  finally
    LService.Free;
  end;
end;

procedure TF_REL_FOPR.ConfigurarGrid;
begin
  DBGrid1.Columns.Clear;
  with DBGrid1.Columns.Add do
  begin
    FieldName := 'COD_FOR';
    Title.Caption := 'Cód. Fornecedor';
    Width := 90;
  end;
  with DBGrid1.Columns.Add do
  begin
    FieldName := 'COD_PRO';
    Title.Caption := 'Cód. Produto';
    Width := 90;
  end;
end;

procedure TF_REL_FOPR.BtnExcluirClick(Sender: TObject);
var
  LService: TRelacionamentoService;
begin
  if dmDados.qryRelacionamento.IsEmpty then Exit;

  if MessageDlg('Deseja remover este vínculo?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    LService := TRelacionamentoService.Create;
    try
      LService.DesvincularProduto(
        dmDados.qryRelacionamento.FieldByName('COD_FOR').AsInteger,
        dmDados.qryRelacionamento.FieldByName('COD_PRO').AsString
      );
      AtualizarGrid;
    finally
      LService.Free;
    end;
  end;
end;

end.

unit fcadprod;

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
  Vcl.Grids,
  Vcl.DBGrids,
  Vcl.StdCtrls,
  Vcl.ExtCtrls,
  Data.DB,
  uModuloDados,
  uProdutosService;

type
  TF_CAD_PROD = class(TForm)
    Label1: TLabel;
    edtCodigo: TEdit;
    Label2: TLabel;
    edtNome: TEdit;
    RG_ESTADO: TRadioGroup;
    BtnIncluir: TButton;
    BtnAltera: TButton;
    BtnExclui: TButton;
    DBGrid1: TDBGrid;
    BtnOK: TButton;
    BtnCancela: TButton;
    edtValor: TEdit;
    Label3: TLabel;
    DataSource1: TDataSource;
    procedure BtnIncluirClick(Sender: TObject);
    procedure BtnAlteraClick(Sender: TObject);
    procedure BtnExcluiClick(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure BtnCancelaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
 private
    procedure CarregarDados;
    procedure LimparCampos;
    procedure ControleInterface(Estado: Integer);
  public
  end;

var
  F_CAD_PROD: TF_CAD_PROD;

implementation

{$R *.DFM}

procedure TF_CAD_PROD.FormShow(Sender: TObject);
begin
  DataSource1.DataSet := dmDados.qryProdutos;
  DBGrid1.DataSource := DataSource1;
  CarregarDados;
  ControleInterface(ESTADO_PARADO);
end;

procedure TF_CAD_PROD.CarregarDados;
begin
  dmDados.qryProdutos.Close;
  dmDados.qryProdutos.Open;
end;

procedure TF_CAD_PROD.BtnOKClick(Sender: TObject);
var
  LService: TProdutosService;
begin
  LService := TProdutosService.Create;
  try
    try
      LService.Salvar(edtCodigo.Text, edtNome.Text,
        StrToCurrDef(edtValor.Text, 0), RG_ESTADO.ItemIndex);

      CarregarDados;
      ControleInterface(ESTADO_PARADO);
      LimparCampos;
    except
      on E: Exception do ShowMessage(E.Message);
    end;
  finally
    LService.Free;
  end;
end;

procedure TF_CAD_PROD.BtnAlteraClick(Sender: TObject);
var
  LService: TProdutosService;
begin
  if dmDados.qryProdutos.IsEmpty then Exit;

  edtCodigo.Text := dmDados.qryProdutos.FieldByName('COD_PRO').AsString;
  edtNome.Text := dmDados.qryProdutos.FieldByName('NOME').AsString;

  LService := TProdutosService.Create;
  try
    edtValor.Text := CurrToStr(LService.ObterValor(edtCodigo.Text));
  finally
    LService.Free;
  end;

  ControleInterface(ESTADO_ALTERACAO);
  edtNome.SetFocus;
end;

procedure TF_CAD_PROD.BtnExcluiClick(Sender: TObject);
var
  LService: TProdutosService;
begin
  if dmDados.qryProdutos.IsEmpty then Exit;

  if MessageDlg('Deseja excluir?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    LService := TProdutosService.Create;
    try
      LService.Excluir(dmDados.qryProdutos.FieldByName('COD_PRO').AsString);
      CarregarDados;
      LimparCampos;
      ControleInterface(ESTADO_PARADO);

      BtnIncluir.Enabled := True;
      BtnAltera.Enabled := False;
      BtnExclui.Enabled := False;
      BtnOK.Enabled := False;
      BtnCancela.Enabled := False;
    finally
      LService.Free;
    end;
  end;
end;

procedure TF_CAD_PROD.ControleInterface(Estado: Integer);
begin
  RG_ESTADO.ItemIndex := Estado;
  BtnIncluir.Enabled := (Estado = ESTADO_PARADO);
  BtnAltera.Enabled  := (Estado = ESTADO_PARADO);
  BtnExclui.Enabled  := (Estado = ESTADO_PARADO);
  BtnOK.Enabled      := (Estado in [ESTADO_INCLUSAO, ESTADO_ALTERACAO]);
  BtnCancela.Enabled := (Estado in [ESTADO_INCLUSAO, ESTADO_ALTERACAO]);
  edtCodigo.Enabled      := (Estado = ESTADO_INCLUSAO);
  edtNome.Enabled      := (Estado in [ESTADO_INCLUSAO, ESTADO_ALTERACAO]);
  edtValor.Enabled      := (Estado in [ESTADO_INCLUSAO, ESTADO_ALTERACAO]);
end;

procedure TF_CAD_PROD.DBGrid1DblClick(Sender: TObject);
var
  LService: TProdutosService;
begin
  if dmDados.qryProdutos.IsEmpty then Exit;

  edtCodigo.Text := dmDados.qryProdutos.FieldByName('COD_PRO').AsString;
  edtNome.Text := dmDados.qryProdutos.FieldByName('NOME').AsString;

  LService := TProdutosService.Create;
  try
    edtValor.Text := CurrToStr(LService.ObterValor(edtCodigo.Text));
  finally
    LService.Free;
  end;

  ControleInterface(ESTADO_PARADO);
  BtnAltera.Enabled := True;
  BtnExclui.Enabled := True;
end;

procedure TF_CAD_PROD.BtnIncluirClick(Sender: TObject);
begin
  LimparCampos;
  ControleInterface(ESTADO_INCLUSAO);
  edtCodigo.SetFocus;
end;

procedure TF_CAD_PROD.BtnCancelaClick(Sender: TObject);
begin
  LimparCampos;
  ControleInterface(ESTADO_PARADO);
end;

procedure TF_CAD_PROD.LimparCampos;
begin
  edtCodigo.Clear;
  edtNome.Clear;
  edtValor.Clear;
end;

end.

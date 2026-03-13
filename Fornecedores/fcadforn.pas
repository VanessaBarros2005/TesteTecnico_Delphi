unit fcadforn;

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
  uFornecedoresService;
type
  TF_CAD_FORN = class(TForm)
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
    DataSource1: TDataSource;
    procedure BtnIncluirClick(Sender: TObject);
    procedure BtnAlteraClick(Sender: TObject);
    procedure BtnExcluiClick(Sender: TObject);
    procedure BtnOKClick(Sender: TObject);
    procedure BtnCancelaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    procedure CarregarDados;
    procedure LimparCampos;
  public
    procedure ControleInterface(Estado: Integer);
  end;

var
  F_CAD_FORN: TF_CAD_FORN;

implementation

{$R *.DFM}

procedure TF_CAD_FORN.CarregarDados;
begin
  dmDados.qryFornecedores.Close;
  dmDados.qryFornecedores.Open;
end;

procedure TF_CAD_FORN.BtnAlteraClick(Sender: TObject);
begin
  if not dmDados.qryFornecedores.IsEmpty then
  begin
    edtCodigo.Text := dmDados.qryFornecedores.FieldByName('COD_FOR').AsString;
    edtNome.Text := dmDados.qryFornecedores.FieldByName('NOME').AsString;
    ControleInterface(ESTADO_ALTERACAO);
    edtNome.SetFocus;
  end;
end;

procedure TF_CAD_FORN.BtnCancelaClick(Sender: TObject);
begin
  LimparCampos;
  ControleInterface(ESTADO_PARADO);
end;

procedure TF_CAD_FORN.BtnExcluiClick(Sender: TObject);
var
  LService: TFornecedoresService;
begin
  if dmDados.qryFornecedores.IsEmpty then Exit;

  if MessageDlg('Confirma a exclusao?', mtConfirmation, [mbYes, mbNo], 0) = mrYes then
  begin
    LService := TFornecedoresService.Create;
    try
      try
        LService.Excluir(dmDados.qryFornecedores.FieldByName('COD_FOR').AsInteger);
        CarregarDados;
      except
        on E: Exception do ShowMessage(E.Message);
      end;
    finally
      LService.Free;
    end;
  end;
end;

procedure TF_CAD_FORN.BtnIncluirClick(Sender: TObject);
begin
  LimparCampos;
  ControleInterface(ESTADO_INCLUSAO);
  edtCodigo.SetFocus;
end;

procedure TF_CAD_FORN.BtnOKClick(Sender: TObject);
var
  LService: TFornecedoresService;
begin
  LService := TFornecedoresService.Create;
  try
    try
      LService.Salvar(StrToIntDef(edtCodigo.Text, 0), edtNome.Text, RG_ESTADO.ItemIndex);

      ControleInterface(ESTADO_PARADO);
      CarregarDados;
      LimparCampos;
    except
      on E: Exception do ShowMessage('Erro ao salvar: ' + E.Message);
    end;
  finally
    LService.Free;
  end;
end;

procedure TF_CAD_FORN.ControleInterface(Estado: Integer);
begin
  RG_ESTADO.ItemIndex := Estado;

  BtnIncluir.Enabled := (Estado = ESTADO_PARADO);
  BtnAltera.Enabled  := (Estado = ESTADO_PARADO);
  BtnExclui.Enabled  := (Estado = ESTADO_PARADO);

  BtnOK.Enabled      := (Estado in [ESTADO_INCLUSAO, ESTADO_ALTERACAO]);
  BtnCancela.Enabled := (Estado in [ESTADO_INCLUSAO, ESTADO_ALTERACAO]);

  edtCodigo.Enabled      := (Estado = ESTADO_INCLUSAO);
  edtNome.Enabled      := (Estado in [ESTADO_INCLUSAO, ESTADO_ALTERACAO]);
end;

procedure TF_CAD_FORN.FormShow(Sender: TObject);
begin
  dmDados.qryFornecedores.Close;
  dmDados.qryFornecedores.SQL.Text := 'SELECT * FROM TBL_FORNEC';
  dmDados.qryFornecedores.Open;

  CarregarDados;
  ControleInterface(ESTADO_PARADO);
end;

procedure TF_CAD_FORN.LimparCampos;
begin
  edtCodigo.Clear;
  edtNome.Clear;
end;

end.

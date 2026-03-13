
unit uModuloDados;

interface

uses
  System.SysUtils,
  System.Classes,
  Vcl.Dialogs,
  Data.DB, Datasnap.DBClient,
  Datasnap.Provider,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Error,
  FireDAC.UI.Intf,
  FireDAC.Phys.Intf,
  FireDAC.Stan.Def,
  FireDAC.Stan.Pool,
  FireDAC.Stan.Async,
  FireDAC.Phys,
  FireDAC.Phys.SQLite,
  FireDAC.Phys.SQLiteDef,
  FireDAC.VCLUI.Wait,
  FireDAC.Comp.Client,
  FireDAC.Stan.Param,
  FireDAC.DatS,
  FireDAC.DApt.Intf,
  FireDAC.DApt,
  FireDAC.Comp.DataSet,
  FireDAC.Stan.ExprFuncs,
  FireDAC.Phys.SQLiteWrapper.Stat;

type
  TdmDados = class(TDataModule)
    Conexao_banco: TFDConnection;
    FDPhysSQLiteDriverLink1: TFDPhysSQLiteDriverLink;
    qryFornecedores: TFDQuery;
    qryProdutos: TFDQuery;
    qryRelacionamento: TFDQuery;
    qryRelatFinal: TFDQuery;
    DataSource1: TDataSource;
    dsFornecedores: TDataSource;
    dsProdutos: TDataSource;
    procedure DataModuleCreate(Sender: TObject);
  end;

var
  dmDados: TdmDados;

implementation
{%CLASSGROUP 'Vcl.Controls.TControl;Data.DB.TDataSource'}

{$R *.dfm}

procedure TdmDados.DataModuleCreate(Sender: TObject);
begin
  try
    Conexao_banco.Params.Values['Database'] := ExtractFilePath(ParamStr(0)) + 'VEC_DATA.db';
    Conexao_banco.Connected := True;

    Conexao_banco.ExecSQL(
      'CREATE TABLE IF NOT EXISTS TBL_FORNEC (' +
      '  COD_FOR INTEGER PRIMARY KEY AUTOINCREMENT, ' +
      '  NOME VARCHAR(100))'
    );

    Conexao_banco.ExecSQL(
      'CREATE TABLE IF NOT EXISTS TBL_PRODUTO (' +
      '  COD_PRO VARCHAR(20) PRIMARY KEY, ' +
      '  NOME VARCHAR(100))'
    );

    Conexao_banco.ExecSQL(
      'CREATE TABLE IF NOT EXISTS TBL_FORPRO (' +
      '  COD_FOR INTEGER, ' +
      '  COD_PRO VARCHAR(20), ' +
      '  VALOR DECIMAL(10,2), ' +
      '  PRIMARY KEY (COD_FOR, COD_PRO))'
    );

    qryFornecedores.Close;
    qryFornecedores.Open('SELECT * FROM TBL_FORNEC');

    qryProdutos.Close;
    qryProdutos.Open('SELECT * FROM TBL_PRODUTO');

    qryRelacionamento.Close;
    qryRelacionamento.Open('SELECT * FROM TBL_FORPRO');

    qryRelatFinal.Close;

  except
    on E: Exception do
      ShowMessage('Erro: ' + E.Message);
  end;
end;
end.

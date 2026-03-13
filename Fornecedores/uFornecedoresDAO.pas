unit uFornecedoresDAO;

interface

uses
  System.SysUtils,
  FireDAC.Comp.Client,
  uModuloDados;

type
  TFornecedoresDAO = class
  public
    procedure Inserir(AID: Integer; ANome: string);
    procedure Alterar(AID: Integer; ANome: string);
    procedure Excluir(AID: Integer);
  end;

implementation

procedure TFornecedoresDAO.Inserir(AID: Integer; ANome: string);
var
  LQuery: TFDQuery;
begin
  LQuery := TFDQuery.Create(nil);
  try
    LQuery.Connection := dmDados.Conexao_banco;

    LQuery.SQL.Text := 'SELECT COD_FOR FROM TBL_FORNEC WHERE COD_FOR = :ID';
    LQuery.ParamByName('ID').AsInteger := AID;
    LQuery.Open;

    if LQuery.IsEmpty then
    begin
      LQuery.SQL.Clear;
      LQuery.SQL.Text := 'INSERT INTO TBL_FORNEC (COD_FOR, NOME) VALUES (:ID, :NOME)';
      LQuery.ParamByName('ID').AsInteger := AID;
      LQuery.ParamByName('NOME').AsString := ANome;
      LQuery.ExecSQL;
    end
    else
      Alterar(AID, ANome);
  finally
    LQuery.Free;
  end;
end;

procedure TFornecedoresDAO.Alterar(AID: Integer; ANome: string);
var
  LQuery: TFDQuery;
begin
  LQuery := TFDQuery.Create(nil);
  try
    LQuery.Connection := dmDados.Conexao_banco;
    LQuery.SQL.Text := 'UPDATE TBL_FORNEC SET NOME = :NOME WHERE COD_FOR = :ID';
    LQuery.ParamByName('ID').AsInteger := AID;
    LQuery.ParamByName('NOME').AsString := ANome;
    LQuery.ExecSQL;
  finally
    LQuery.Free;
  end;
end;

procedure TFornecedoresDAO.Excluir(AID: Integer);
var
  LQuery: TFDQuery;
begin
  LQuery := TFDQuery.Create(nil);
  try
    LQuery.Connection := dmDados.Conexao_banco;

    LQuery.SQL.Text := 'DELETE FROM TBL_FORPRO WHERE COD_FOR = :ID';
    LQuery.ParamByName('ID').AsInteger := AID;
    LQuery.ExecSQL;

    LQuery.SQL.Clear;
    LQuery.SQL.Text := 'DELETE FROM TBL_FORNEC WHERE COD_FOR = :ID';
    LQuery.ParamByName('ID').AsInteger := AID;
    LQuery.ExecSQL;
  finally
    LQuery.Free;
  end;
end;

end.

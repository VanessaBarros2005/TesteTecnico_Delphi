unit uProdutosDAO;

interface

uses
  System.SysUtils,
  uModuloDados,
  FireDAC.Comp.Client;

type
  TProdutosDAO = class
  public
    function BuscarPrimeiroFornecedor: Integer;
    procedure Inserir(AID: string; ANome: string; AValor: Currency; ACodFor: Integer);
    procedure Alterar(AID: string; ANome: string; AValor: Currency; ACodFor: Integer);
    procedure Excluir(AID: string);
    function BuscarValorRelacionamento(ACodigo: string): Currency;
    procedure AtualizarProdutoComValor(ACodigo, ANome, AValor: string);
  end;

implementation

procedure TProdutosDAO.AtualizarProdutoComValor(ACodigo, ANome, AValor: string);
begin

  dmDados.Conexao_banco.ExecSQL(
    'UPDATE TBL_PRODUTO SET NOME = :NOME WHERE COD_PRO = :COD',
    [ANome, ACodigo]
  );

  dmDados.Conexao_banco.ExecSQL(
    'UPDATE TBL_FORPRO SET VALOR = :VALOR WHERE COD_PRO = :COD',
    [AValor, ACodigo]
  );
end;

function TProdutosDAO.BuscarPrimeiroFornecedor: Integer;
var
  LQuery: TFDQuery;
begin
  Result := 1;
  LQuery := TFDQuery.Create(nil);
  try
    LQuery.Connection := dmDados.Conexao_banco;
    LQuery.SQL.Text := 'SELECT COD_FOR FROM TBL_FORNEC LIMIT 1';
    LQuery.Open;
    if not LQuery.IsEmpty then
      Result := LQuery.FieldByName('COD_FOR').AsInteger;
  finally
    LQuery.Free;
  end;
end;

function TProdutosDAO.BuscarValorRelacionamento(ACodigo: string): Currency;
begin
  Result := dmDados.Conexao_banco.ExecSQLScalar(
    'SELECT VALOR FROM TBL_FORPRO WHERE COD_PRO = :COD', [ACodigo]);
end;

procedure TProdutosDAO.Inserir(AID: string; ANome: string; AValor: Currency; ACodFor: Integer);
var
  LQuery: TFDQuery;
begin
  LQuery := TFDQuery.Create(nil);
  try
    LQuery.Connection := dmDados.Conexao_banco;

    LQuery.SQL.Text := 'SELECT COD_PRO FROM TBL_PRODUTO WHERE COD_PRO = :ID';
    LQuery.ParamByName('ID').AsString := AID;
    LQuery.Open;

    if LQuery.IsEmpty then
    begin
      LQuery.Close;
      LQuery.SQL.Text := 'INSERT INTO TBL_PRODUTO (COD_PRO, NOME) VALUES (:ID, :NOME)';
      LQuery.ParamByName('ID').AsString := AID;
      LQuery.ParamByName('NOME').AsString := ANome;
      LQuery.ExecSQL;
    end
    else
    begin
      LQuery.Close;
      LQuery.SQL.Text := 'UPDATE TBL_PRODUTO SET NOME = :NOME WHERE COD_PRO = :ID';
      LQuery.ParamByName('ID').AsString := AID;
      LQuery.ParamByName('NOME').AsString := ANome;
      LQuery.ExecSQL;
    end;

    LQuery.SQL.Clear;
    LQuery.SQL.Text := 'SELECT 1 FROM TBL_FORPRO WHERE '+
      'COD_FOR = :FOR AND COD_PRO = :PRO';
    LQuery.ParamByName('FOR').AsInteger := ACodFor;
    LQuery.ParamByName('PRO').AsString  := AID;
    LQuery.Open;

    if LQuery.IsEmpty then
    begin
      LQuery.Close;
      LQuery.SQL.Text := 'INSERT INTO TBL_FORPRO (COD_FOR, COD_PRO, VALOR) '+
        'VALUES (:FOR, :PRO, :VAL)';
      LQuery.ParamByName('FOR').AsInteger := ACodFor;
      LQuery.ParamByName('PRO').AsString  := AID;
      LQuery.ParamByName('VAL').AsCurrency := AValor;
      LQuery.ExecSQL;
    end
    else
    begin
      LQuery.Close;
      LQuery.SQL.Text := 'UPDATE TBL_FORPRO SET VALOR = :VAL WHERE '+
        'COD_FOR = :FOR AND COD_PRO = :PRO';
      LQuery.ParamByName('FOR').AsInteger := ACodFor;
      LQuery.ParamByName('PRO').AsString  := AID;
      LQuery.ParamByName('VAL').AsCurrency := AValor;
      LQuery.ExecSQL;
    end;
  finally
    LQuery.Free;
  end;
end;

procedure TProdutosDAO.Alterar(AID: string; ANome: string; AValor: Currency; ACodFor: Integer);
begin
  Inserir(AID, ANome, AValor, ACodFor);
end;

procedure TProdutosDAO.Excluir(AID: string);
var
  LQuery: TFDQuery;
begin
  LQuery := TFDQuery.Create(nil);
  try
    LQuery.Connection := dmDados.Conexao_banco;
    LQuery.SQL.Text := 'DELETE FROM TBL_FORPRO WHERE COD_PRO = :ID';
    LQuery.ParamByName('ID').AsString := AID;
    LQuery.ExecSQL;

    LQuery.SQL.Clear;
    LQuery.SQL.Text := 'DELETE FROM TBL_PRODUTO WHERE COD_PRO = :ID';
    LQuery.ParamByName('ID').AsString := AID;
    LQuery.ExecSQL;
  finally
    LQuery.Free;
  end;
end;

end.

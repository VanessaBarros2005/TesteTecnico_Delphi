unit URelacionamentoDAO;

interface

uses
  System.SysUtils, FireDAC.Comp.Client, uModuloDados, Data.DB;

type
  TRelacionamentoDAO = class
  public
    procedure InserirVinculo(ACodFor: Integer; ACodPro: string; AValor: Currency);
    procedure ExcluirVinculo(ACodFor: Integer; ACodPro: string);
    procedure ListarRelacionamentoCompleto(AQry: TFDQuery);
    procedure ListarParaRelatorio(AQry: TFDQuery);
    procedure ObterListaFornecedores(AQry: TFDQuery);
    procedure ObterListaProdutos(AQry: TFDQuery);
  end;

implementation

procedure TRelacionamentoDAO.ObterListaFornecedores(AQry: TFDQuery);
begin
  AQry.Close;
  AQry.SQL.Text := 'SELECT COD_FOR, NOME FROM TBL_FORNEC ORDER BY COD_FOR';
  AQry.Open;
end;

procedure TRelacionamentoDAO.ObterListaProdutos(AQry: TFDQuery);
begin
  AQry.Close;
  AQry.SQL.Text := 'SELECT COD_PRO, NOME FROM TBL_PRODUTO ORDER BY COD_PRO';
  AQry.Open;
end;

procedure TRelacionamentoDAO.ListarRelacionamentoCompleto(AQry: TFDQuery);
begin
  try
    AQry.Close;
    AQry.SQL.Text := 'SELECT COD_FOR, COD_PRO, VALOR FROM TBL_FORPRO ORDER BY COD_FOR';
    AQry.Open;
  except
    on E: Exception do
      raise Exception.Create('Erro ao listar dados: ' + E.Message);
  end;
end;

procedure TRelacionamentoDAO.ListarParaRelatorio(AQry: TFDQuery);
begin
  try
    AQry.Close;
    AQry.SQL.Text := 'SELECT F.NOME AS FORNECEDOR, P.NOME AS PRODUTO, FP.VALOR ' +
                     'FROM TBL_FORPRO FP ' +
                     'INNER JOIN TBL_FORNEC F ON F.COD_FOR = FP.COD_FOR ' +
                     'INNER JOIN TBL_PRODUTO P ON P.COD_PRO = FP.COD_PRO ' +
                     'ORDER BY F.NOME, P.NOME';
    AQry.Open;
  except
    on E: Exception do
      raise Exception.Create('Erro ao gerar dados para o relatório: ' + E.Message);
  end;
end;

procedure TRelacionamentoDAO.InserirVinculo(ACodFor: Integer; ACodPro: string; AValor: Currency);
begin
  try
    if dmDados.Conexao_banco.InTransaction then
      dmDados.Conexao_banco.Rollback;

    dmDados.Conexao_banco.StartTransaction;
    try
      dmDados.Conexao_banco.ExecSQL(
        'INSERT OR IGNORE INTO TBL_FORPRO (COD_FOR, COD_PRO, VALOR) ' +
        'SELECT :FOR, :PRO, COALESCE((SELECT MAX(VALOR) FROM TBL_FORPRO ' +
        'WHERE COD_PRO = :PRO), 0) ' +
        'LIMIT 1',
        [ACodFor, ACodPro]
      );

      dmDados.Conexao_banco.Commit;
    except
      on E: Exception do
      begin
        dmDados.Conexao_banco.Rollback;
        raise Exception.Create('Erro ao gravar: ' + E.Message);
      end;
    end;
  finally
    ListarRelacionamentoCompleto(dmDados.qryRelacionamento);
  end;
end;

procedure TRelacionamentoDAO.ExcluirVinculo(ACodFor: Integer; ACodPro: string);
begin
  try
    if dmDados.Conexao_banco.InTransaction then
      dmDados.Conexao_banco.Rollback;

    dmDados.Conexao_banco.StartTransaction;
    try
      dmDados.Conexao_banco.ExecSQL(
        'DELETE FROM TBL_FORPRO WHERE COD_FOR = :FOR AND COD_PRO = :PRO',
        [ACodFor, ACodPro]
      );

      dmDados.Conexao_banco.Commit;
    except
      on E: Exception do
      begin
        dmDados.Conexao_banco.Rollback;
        raise Exception.Create('Erro ao excluir: ' + E.Message);
      end;
    end;
  finally
    ListarRelacionamentoCompleto(dmDados.qryRelacionamento);
  end;
end;

end.

program project1;

{$mode objfpc}{$H+}

uses
  Interfaces,
  Forms,
  Unit1; // <-- Inclui a sua unidade principal ao projeto

{$R *.res}

begin
  RequireDerivedFormResource:=True;
  Application.Scaled:=True;
  Application.Initialize;
  // Cria a instância do seu formulário, usando os nomes corretos da sua unidade
  Application.CreateForm(TCalculadora, Calculadora);
  Application.Run;
end.

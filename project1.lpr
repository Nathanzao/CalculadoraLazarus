program project1;

{$mode objfpc}{$H+}

uses
  Interfaces,
  Forms,
  Unit1;

{$R *.res}

begin
  RequireDerivedFormResource:=True;
  Application.Scaled:=True; // Esta linha é opcional, para telas de alta resolução
  Application.Initialize;
  Application.CreateForm(TCalculadora, Calculadora);
  Application.Run;
end.

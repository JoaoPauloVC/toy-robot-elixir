defmodule ToyRobot.InterpretadorComandosTest do
  use ExUnit.Case, async: true
  alias ToyRobot.InterpretadorComandos
  doctest InterpretadorComandos

  test "interpreta todos os tipos de comandos" do
    comandos = ["POSICIONAR 1,2,NORTE", "MOVER", "ESQUERDA", "DIREITA", "REPORTAR"]
    comandos |> InterpretadorComandos.interpretar_lista()
  end

  test "marca um comando quando ele é inválido" do
    comandos = ["RODAR", "GIRAR", "DESTRUIR"]
    output = comandos |> InterpretadorComandos.interpretar_lista()

    assert output ==
             [
               {:comando_invalido, "RODAR"},
               {:comando_invalido, "GIRAR"},
               {:comando_invalido, "DESTRUIR"}
             ]
  end
end

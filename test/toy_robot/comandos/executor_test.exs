defmodule ToyRobot.Comandos.ExecutorTest do
  use ExUnit.Case, async: true
  alias ToyRobot.Comandos.Executor
  alias ToyRobot.Simulacao
  doctest Executor

  test "executa um comando de posicionamento válido" do
    %Simulacao{robo: robo} =
      Executor.executar([{:posicionar, %{norte: 1, leste: 2, direcao: :norte}}])

    assert robo.norte == 1
    assert robo.leste == 2
    assert robo.direcao == :norte
  end

  test "não cria uma simulação se o posicionamento for inválido" do
    simulacao =
      Executor.executar([{:posicionar, %{norte: 10, leste: 10, direcao: :norte}}])

    assert simulacao == nil
  end

  test "ignora outros comandos até um posicionamento válido" do
  end
end

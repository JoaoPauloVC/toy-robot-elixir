defmodule ToyRobot.Comandos.Executor do
  alias ToyRobot.{Simulacao, Mesa}
  #   def ler_arquivo(arquivo) do
  #     arquivo |> File.stream!() |> Enum.map(&String.trim/1) |> Enum.to_list()
  #   end

  def executar([{:posicionar, posicionamento} | resto]) do
    case Simulacao.posicionar(%Mesa{}, posicionamento) do
      {:ok, simulacao} -> simulacao
      {:erro, :posicionamento_invalido} -> executar(resto)
    end
  end

  def executar([]), do: nil
end

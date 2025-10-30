# Exemplo de concorrência em Elixir usando processos

# Função para simular trabalho em um processo
defmodule Worker do
  def work(name, times) do
    Enum.each(1..times, fn i ->
      IO.puts("#{name} - Trabalho #{i}")
      :timer.sleep(1000) # Simula trabalho por 1 segundo
    end)
    IO.puts("#{name} terminou!")
  end
end

# Criando processos concorrentes
IO.puts("Iniciando processos concorrentes...")

# Iniciar 3 processos simultâneos
spawn(Worker, :work, ["Processo-1", 3])
spawn(Worker, :work, ["Processo-2", 2])
spawn(Worker, :work, ["Processo-3", 4])

IO.puts("Todos os processos foram iniciados!")

# Esperar um tempo para ver os resultados
:timer.sleep(8000)

# Exemplo de envio e recepção de mensagens entre processos
IO.puts("\n--- Exemplo de comunicação entre processos ---")

parent = self()

# Criar um novo processo que envia mensagem de volta ao processo pai
spawn(fn ->
  send(parent, {:hello, "Olá do processo filho!"})
end)

# Receber a mensagem
receive do
  {:hello, message} ->
    IO.puts("Mensagem recebida: #{message}")
after
  5000 ->
    IO.puts("Nenhuma mensagem recebida após 5 segundos")
end

# Exemplo usando Task para facilitar a concorrência
IO.puts("\n--- Exemplo usando Task ---")

task1 = Task.async(fn -> 
  :timer.sleep(2000)
  "Resultado da Task 1"
end)

task2 = Task.async(fn -> 
  :timer.sleep(1000)
  "Resultado da Task 2"
end)

# Coletar os resultados
result1 = Task.await(task1)
result2 = Task.await(task2)

IO.puts("Resultado 1: #{result1}")
IO.puts("Resultado 2: #{result2}")

IO.puts("Exemplo de concorrência concluído!")
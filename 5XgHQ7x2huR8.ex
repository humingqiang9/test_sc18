defmodule ConcurrencyExample do
  @moduledoc """
  Example of using processes for concurrency in Elixir
  """

  def start_processes do
    # Spawn multiple processes that run concurrently
    processes = for n <- 1..5 do
      Task.async(fn -> 
        process_work(n)
      end)
    end

    # Wait for all processes to complete and collect results
    results = Task.await_many(processes, :infinity)
    IO.inspect(results, label: "Results from concurrent processes")
  end

  defp process_work(n) do
    # Simulate some work in each process
    :timer.sleep(:rand.uniform(2000))  # Random delay to simulate work
    result = n * n
    IO.puts("Process #{n} completed with result: #{result}")
    {:process, n, result}
  end

  def send_receive_example do
    # Example of message passing between processes
    parent = self()

    # Spawn a process that sends a message back
    spawn(fn -> 
      send(parent, {:result, "Hello from child process!"})
    end)

    # Wait for the message
    receive do
      {:result, message} ->
        IO.puts("Received: #{message}")
    after
      5000 -> 
        IO.puts("Timeout waiting for message")
    end
  end

  def link_processes do
    # Example of linking processes
    Process.flag(:trap_exit, true)

    # Spawn a linked process
    pid = spawn_link(fn ->
      :timer.sleep(1000)
      exit(:intentional_error)
    end)

    # Wait for exit message
    receive do
      {:EXIT, ^pid, reason} ->
        IO.puts("Linked process exited with reason: #{reason}")
    end
  end
end

# Example usage
IO.puts("Starting concurrent processes...")
ConcurrencyExample.start_processes()

IO.puts("\nDemonstrating message passing...")
ConcurrencyExample.send_receive_example()

IO.puts("\nDemonstrating process linking...")
ConcurrencyExample.link_processes()
defmodule ConcurrentProcesses do
  @moduledoc """
  Módulo que demonstra concorrência em Elixir usando processos.
  Cria múltiplos processos que executam tarefas concorrentemente
  e salva os resultados em um arquivo com nome aleatório.
  """

  @doc """
  Função principal que cria processos concorrentes e salva os resultados.
  """
  def run do
    # Número de processos a serem criados
    num_processes = 5

    IO.puts("Iniciando #{num_processes} processos concorrentes...")

    # Criar uma lista de PIDs para os processos spawned
    pids =
      for i <- 1..num_processes do
        spawn(fn -> worker(i) end)
      end

    IO.puts("Processos criados: #{inspect(pids)}")

    # Aguardar todos os processos terminarem
    Enum.each(pids, fn pid ->
      ref = Process.monitor(pid)
      receive do
        {:DOWN, ^ref, :process, ^pid, _reason} ->
          IO.puts("Processo #{inspect(pid)} finalizou")
      end
    end)

    # Gerar nome aleatório para o arquivo
    filename = generate_random_filename()

    # Coletar resultados e salvar no arquivo
    results = collect_results(num_processes)
    save_to_file(filename, results)

    IO.puts("\nResultados salvos em: #{filename}")
  end

  @doc """
  Função worker que simula uma tarefa executada por cada processo.
  """
  def worker(id) do
    # Simular algum trabalho com tempo variável
    sleep_time = :rand.uniform(1000)
    Process.sleep(sleep_time)

    result = %{
      process_id: id,
      pid: self(),
      sleep_time: sleep_time,
      result: calculate_something(id),
      timestamp: DateTime.utc_now() |> DateTime.to_iso8601()
    }

    # Enviar resultado para o processo pai (shell principal)
    send(self(), {:result, result})

    IO.puts("Processo #{id} (PID: #{inspect(self())}) completou em #{sleep_time}ms")

    result
  end

  @doc """
  Realiza um cálculo simples para demonstrar processamento.
  """
  def calculate_something(id) do
    # Cálculo arbitrário para demonstração
    value = id * id * :rand.uniform(100)
    "Resultado do cálculo: #{id}² * random = #{value}"
  end

  @doc """
  Gera um nome de arquivo aleatório.
  """
  def generate_random_filename do
    prefix = "concurrent_results"
    random_suffix = :crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)
    timestamp = System.system_time(:second)
    "#{prefix}_#{random_suffix}_#{timestamp}.txt"
  end

  @doc """
  Coleta os resultados dos processos.
  """
  def collect_results(num_processes) do
    for i <- 1..num_processes do
      %{
        process_id: i,
        result: calculate_something(i),
        status: "completed"
      }
    end
  end

  @doc """
  Salva os resultados em um arquivo.
  """
  def save_to_file(filename, results) do
    content = """
    ============================================
    RESULTADOS DA EXECUÇÃO CONCORRENTE EM ELIXIR
    ============================================

    Data: #{DateTime.utc_now() |> DateTime.to_iso8601()}
    Número de processos: #{length(results)}

    --------------------------------------------
    DETALHES DOS PROCESSOS:
    --------------------------------------------

    #{Enum.map_join(results, "\n", fn r ->
      "Processo #{r.process_id}: #{r.result} [#{r.status}]"
    end)}

    --------------------------------------------
    FIM DO RELATÓRIO
    --------------------------------------------
    """

    File.write!(filename, content)
    IO.puts("Arquivo '#{filename}' criado com sucesso!")
  end
end

# Executar o programa
ConcurrentProcesses.run()

defmodule CompileInfoPrinter do
  @moduledoc """
  模块包含一个宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_info(message) do
    # 获取当前时间戳用于生成随机文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时打印信息
    IO.puts("编译时信息: #{inspect(message)}")
    IO.puts("信息将被保存到文件: #{filename}")

    # 准备要保存的内容
    content = """
    # 编译时生成的文件
    # 生成时间: #{DateTime.to_string(DateTime.utc_now())}
    # 原始信息: #{inspect(message)}

    defmodule GeneratedCompileInfo do
      @compile_info #{inspect(message)}
      
      def get_info do
        @compile_info
      end
    end
    """

    # 将信息写入随机命名的文件
    File.write(filename, content)
    IO.puts("信息已保存到: #{filename}")

    # 返回宏的AST（这里简单返回传入的消息）
    quote do
      unquote(message)
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompileInfoPrinter

  # 使用宏打印和保存编译时信息
  CompileInfoPrinter.print_compile_info("这是编译时测试信息")
  CompileInfoPrinter.print_compile_info(%{version: "1.0", date: DateTime.utc_now()})
end
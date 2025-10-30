# Elixir 编译时信息打印宏

此文件定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 代码说明

`print_compile_info.ex` 文件包含以下组件：

1. `CompileInfoPrinter` 模块 - 包含主要的宏定义
2. `print_compile_info/1` 宏 - 在编译时执行，打印信息并保存到文件
3. `TestModule` 示例 - 演示如何使用宏

## 宏功能

- 在编译时打印传入的信息
- 生成带时间戳和随机后缀的文件名
- 将信息保存到随机命名的 `.ex` 文件中
- 创建一个包含原始信息的模块

## 代码结构

```elixir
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

    # 返回宏的AST
    quote do
      unquote(message)
    end
  end
end
```

## 使用方法

要运行此代码，您需要安装Elixir：

```bash
# 安装Elixir (Ubuntu/Debian)
wget https://packages.erlang-solutions.com/erlang-solutions_2.0_all.deb
sudo dpkg -i erlang-solutions_2.0_all.deb
sudo apt update
sudo apt install esl-erlang elixir

# 运行代码
elixir print_compile_info.ex
```

编译时，宏会执行并生成新的 `.ex` 文件，其中包含编译时信息。
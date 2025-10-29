with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   package TIO renames Ada.Text_IO;
   package IIO renames Ada.Integer_Text_IO;
   
   -- 定义任务类型
   task type Message_Task is
      entry Start(Id: in Integer);
   end Message_Task;
   
   -- 任务实现
   task body Message_Task is
      My_Id : Integer;
      subtype Count_Range is Integer range 1..5;
      package Rand is new Ada.Numerics.Discrete_Random(Count_Range);
      Gen : Rand.Generator;
      Count : Integer;
   begin
      accept Start(Id: in Integer) do
         My_Id := Id;
      end Start;
      
      Rand.Reset(Gen);
      
      for I in 1..3 loop  -- 每个任务打印3条消息
         Count := Rand.Random(Gen) * 100;  -- 生成随机延迟
         TIO.Put_Line("Task" & Integer'Image(My_Id) & " - Message" & Integer'Image(I) & 
                     " (delay: " & Integer'Image(Count) & "ms)");
         delay Duration(Count)/1000.0;  -- 延迟（以秒为单位）
      end loop;
      
      TIO.Put_Line("Task" & Integer'Image(My_Id) & " completed.");
   end Message_Task;
   
   -- 声明任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;

begin
   TIO.Put_Line("Starting parallel tasks...");
   
   -- 启动任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   
   TIO.Put_Line("All tasks started. Waiting for completion...");
   
   -- 主程序等待一段时间以允许任务完成
   delay 2.0;
   
   TIO.Put_Line("Main program ending.");
end Parallel_Messages;
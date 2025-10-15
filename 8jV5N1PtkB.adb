with Ada.Text_IO;
with Ada.Integer_Text_IO;

procedure PtkB is
   task type Printer_Task(Id : Integer);
   task body Printer_Task is
   begin
      for I in 1..5 loop
         Ada.Text_IO.Put("Task " & Integer'Image(Id) & " printing message ");
         Ada.Integer_Text_IO.Put(I, 0);
         Ada.Text_IO.New_Line;
         delay 0.2; -- 等待0.2秒
      end loop;
   end Printer_Task;

   Task1 : Printer_Task(1);
   Task2 : Printer_Task(2);
   Task3 : Printer_Task(3);

begin
   Ada.Text_IO.Put_Line("Main program started");
   delay 2.0; -- 等待所有任务完成
   Ada.Text_IO.Put_Line("Main program ending");
end PtkB;
with Ada.Text_IO; use Ada.Text_IO;

procedure Parallel_Print is

   task type Printer_Task is
      entry Start (Message : in String);
   end Printer_Task;

   task body Printer_Task is
      Msg : String (1 .. 100);
      Len : Natural;
   begin
      accept Start (Message : in String) do
         Len := Message'Length;
         Msg (1 .. Len) := Message;
      end Start;
      Put_Line ("Task: " & Msg (1 .. Len));
   end Printer_Task;

   Task1 : Printer_Task;
   Task2 : Printer_Task;
   Task3 : Printer_Task;

begin
   Task1.Start ("Hello from Task 1");
   Task2.Start ("Hello from Task 2");
   Task3.Start ("Hello from Task 3");

   Put_Line ("Main program completed.");
end Parallel_Print;

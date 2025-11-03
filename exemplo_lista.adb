with Lista_Generica;
with Ada.Text_IO; use Ada.Text_IO;

procedure Exemplo_Lista is
   package Integer_Lista is new Lista_Generica (Integer);
   use Integer_Lista;
   
   Minha_Lista : Lista;
   Valor : Integer := 0;
begin
   Put_Line("Criando uma lista de inteiros e adicionando alguns valores...");
   
   Adicionar_Item(Minha_Lista, 10);
   Adicionar_Item(Minha_Lista, 20);
   Adicionar_Item(Minha_Lista, 30);
   
   Put_Line("Tamanho da lista: " & Integer'Image(Tamanho(Minha_Lista)));
   
   if not Esta_Vazia(Minha_Lista) then
      Put_Line("A lista não está vazia.");
   end if;
   
   Put_Line("Removendo o valor 20 da lista...");
   Remover_Item(Minha_Lista, 20);
   
   Put_Line("Tamanho da lista após remoção: " & Integer'Image(Tamanho(Minha_Lista)));
   
   Put_Line("Limpando a lista...");
   Limpar(Minha_Lista);
   
   Put_Line("Tamanho da lista após limpeza: " & Integer'Image(Tamanho(Minha_Lista)));
   
   if Esta_Vazia(Minha_Lista) then
      Put_Line("A lista está vazia.");
   end if;
   
   Put_Line("Exemplo concluído com sucesso!");
end Exemplo_Lista;
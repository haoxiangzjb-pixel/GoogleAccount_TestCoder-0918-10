with Ada.Unchecked_Deallocation;

package body Lista_Generica is

    procedure Adicionar_Item (L : in out Lista; Item : in Item_Type) is
        Novo_No : Ptr := new Node;
    begin
        Novo_No.all.Valor := Item;
        Novo_No.all.Proximo := L.Cabeca;
        L.Cabeca := Novo_No;
        L.Tamanho_Atual := L.Tamanho_Atual + 1;
    end Adicionar_Item;

    procedure Remover_Item (L : in out Lista; Item : in Item_Type) is
        Atual : Ptr := L.Cabeca;
        Anterior : Ptr := null;
        Achou : Boolean := False;
    begin
        while Atual /= null and not Achou loop
            if Atual.all.Valor = Item then
                if Anterior = null then
                    -- Remover o primeiro elemento
                    L.Cabeca := Atual.all.Proximo;
                else
                    Anterior.all.Proximo := Atual.all.Proximo;
                end if;
                
                declare
                    procedure Libera is new Ada.Unchecked_Deallocation (Node, Ptr);
                begin
                    Libera (Atual);
                end;
                
                L.Tamanho_Atual := L.Tamanho_Atual - 1;
                Achou := True;
            else
                Anterior := Atual;
                Atual := Atual.all.Proximo;
            end if;
        end loop;
    end Remover_Item;

    function Tamanho (L : in Lista) return Natural is
    begin
        return L.Tamanho_Atual;
    end Tamanho;

    function Esta_Vazia (L : in Lista) return Boolean is
    begin
        return L.Tamanho_Atual = 0;
    end Esta_Vazia;

    procedure Limpar (L : in out Lista) is
        Atual : Ptr := L.Cabeca;
        Prox : Ptr;
    begin
        while Atual /= null loop
            Prox := Atual.all.Proximo;
            declare
                procedure Libera is new Ada.Unchecked_Deallocation (Node, Ptr);
            begin
                Libera (Atual);
            end;
            Atual := Prox;
        end loop;
        L.Cabeca := null;
        L.Tamanho_Atual := 0;
    end Limpar;

end Lista_Generica;
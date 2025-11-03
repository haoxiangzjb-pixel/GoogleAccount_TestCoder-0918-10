generic
    type Item_Type is private;
package Lista_Generica is
    type Lista is limited private;
    
    procedure Adicionar_Item (L : in out Lista; Item : in Item_Type);
    procedure Remover_Item (L : in out Lista; Item : in Item_Type);
    function Tamanho (L : in Lista) return Natural;
    function Esta_Vazia (L : in Lista) return Boolean;
    procedure Limpar (L : in out Lista);
    
private
    type Node;
    type Ptr is access Node;
    type Node is record
        Valor : Item_Type;
        Proximo : Ptr := null;
    end record;
    
    type Lista is record
        Cabeca : Ptr := null;
        Tamanho_Atual : Natural := 0;
    end record;
end Lista_Generica;
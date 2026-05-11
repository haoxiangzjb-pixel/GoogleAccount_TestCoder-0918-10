// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Inicializador {
    // Variáveis de estado
    uint256 private valorInicial;
    address private proprietario;
    bool private ativo;

    // Construtor para inicializar as variáveis
    constructor(uint256 _valorInicial, address _proprietario, bool _ativo) {
        valorInicial = _valorInicial;
        proprietario = _proprietario;
        ativo = _ativo;
    }

    // Funções getter para recuperar os valores
    function getValorInicial() public view returns (uint256) {
        return valorInicial;
    }

    function getProprietario() public view returns (address) {
        return proprietario;
    }

    function getAtivo() public view returns (bool) {
        return ativo;
    }
}

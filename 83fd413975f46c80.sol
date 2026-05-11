// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Inicializador {
    uint256 private valorInicial;
    address private proprietario;
    bool private ativo;

    constructor(uint256 _valorInicial, address _proprietario, bool _ativo) {
        valorInicial = _valorInicial;
        proprietario = _proprietario;
        ativo = _ativo;
    }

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

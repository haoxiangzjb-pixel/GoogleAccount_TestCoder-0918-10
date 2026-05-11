-module(power).
-export([pow/2]).

%% pow(Base, Exponent) - Calcula Base^Exponent de forma recursiva
%% Caso base: cualquier número elevado a 0 es 1
pow(_Base, 0) ->
    1;
%% Exponente positivo: Base * Base^(Exponent-1)
pow(Base, Exponent) when Exponent > 0 ->
    Base * pow(Base, Exponent - 1);
%% Exponente negativo: 1 / Base^(-Exponent)
pow(Base, Exponent) when Exponent < 0 ->
    1 / pow(Base, -Exponent).

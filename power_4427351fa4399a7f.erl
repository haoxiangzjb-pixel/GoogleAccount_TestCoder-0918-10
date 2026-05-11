-module(power_4427351fa4399a7f).
-export([pow/2]).

%% Recursive function to calculate Base^Exponent
%% pow(Base, Exponent) -> Base raised to the power of Exponent
pow(_Base, 0) ->
    1;
pow(Base, Exponent) when Exponent > 0 ->
    Base * pow(Base, Exponent - 1);
pow(Base, Exponent) when Exponent < 0 ->
    1 / pow(Base, -Exponent).

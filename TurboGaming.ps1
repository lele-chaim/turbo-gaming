# =====================================================================
#  TURBO GAMING  -  ottimizzatore automatico per giocare
#  Parte da solo all'accensione, resta nascosto (logo vicino
#  all'orologio) e quando apri un gioco:
#    - mette il piano energetico "Prestazioni elevate"
#    - da' priorita' alta al gioco
#    - chiude i programmi inutili che girano di nascosto
#    - libera la RAM se sta per finire
#  Quando chiudi il gioco rimette tutto come prima.
# =====================================================================
param([switch]$Installa, [switch]$Disinstalla, [switch]$Apri)

# ------------------- PERSONALIZZAZIONE SVILUPPATORE -------------------
$Versione     = '1.1'
$Sviluppatore = 'E.C.A. Software'
$SitoWeb      = 'https://eca-software.netlify.app'
# Icona del programma: logo E.C.A. Software su sfondo blu (PNG in Base64).
$LogoBase64 = @'
iVBORw0KGgoAAAANSUhEUgAAAQAAAAEACAYAAABccqhmAABGYklEQVR42u2deZhU1bX237X3Gaqqq6u7GZpZZhBEESdk0CYiTonRXC8mN4lJHKJRr7mawZiR
+CU3gxlursYYjaLG5CaKMWZwHlEBEQ1OgMyggMzdXT1U1Tln7/X9cU5VVzc9gQ3djfv3PPWoWF2cOn3Wu9dae+21CD2VeSyqALFw5QLGggtV8f86/nJONIj6
UYrtIziom0agBFhPBwmLoUuJ5HiwhsHQZZAAs1pNEHVgHYDEYgY3klW6RJL/bolObnjtDmps9jNzH5BVE+fSQkDjRuqRDyT1qKthpqpZz8uFs2Y1u2ETL63p
o9ifrIhOIeJpYBoP0GCSjkvCBghgHQBggDVYeeaBNXS9sUgHIAGAQMKKHjcfrLwcwNtAvJqZlkjmFyXZb6y8q3xvswXt+efFwudnKRCxEYCWq/3zEAsXUpD/
o3GX7zqSEJ+mdXA+oGcKy+1DMgbWAVjlwNoDtGJQJBRc+C4EIjKPq+EgLFAcrjIAKPons4CQRMIBSRckLLDKQge5vYB4SQjrYUZmyZo7+r+T/5iqKrYWzuoZ
XkH3GspclgCABaQAYOSl2wc4MnmOZnUesTpLOKUuswIHGbDyNQOaCAQmAoF6nAdj+NBKAxgMYmYGEyBI2oKsOIgktFeXY5KPC5J/81T9oxvvGrijtef/wyMA
81jg++C8KzTqkj2TLMv+PLO6SNqlA5gDaK8ezEpFi7kAWlvVOdLjJmHuiZGN4fCx8+bPGEWPGrXqLgDQzAwiKYWTBJEF5dftIJL3BYF/74b5fd/Oh774Pqg7
PIJDbClMmAuRV7wxV9TNIeaLoINPSqfM0X4aWnntGD1H95XDWIxkGIuRBSIR/hnrKB9gMHR1HtBqesZYAxyEzxorhElnih5ZalMMhHSksFNQXq0HYd3PRPet
u730qYJHsAAaOHQ5Ajqk7n5k+KMu2TNJCnmTsJyziSwoLw1mHRBB7mP0rAsGT8IBCQcgAisP2k9DZXZB5aoR1G2GDhqggwb46fUgktF9Nxg+qJUQmBXs1GgI
qwTCKoFVOhzSrYCM94ewU2GCkBmsvTA/VRAEsW8igaGIhCWdFJgD6MB7TGl1fcEjKLKV3i8A8zi8AzeSHvu5d4eQm/oBA58RMuZoL62ZmAlCNL+WMJsPkiAZ
A0kHHGQQNG6Hn16H3J634KfXIWjYBu2lwUEjOK/CJELjhzF+Q9eaSstnjKwEhJOCVTIYdmoM3L5Hw06NgZUYCLLiYOWBVTb0EEi0NDdmaE1MJJyU0CrrEfBH
zqW/u/b3R2wttpveKwBFSjb2sr3XkHC+Iyy3UuVqwGBFINnaak/SBck4tF8Pr3olcnveQG7Pcvi166G8WoB1aOTCBgmJ8GOojVjNYDgY5sIAK7BWgPZDcSAB
6ZTBLhsNt+8UuH0nw6mYCGEnwSoDVrlWvYK8LUi3HDrI7WTt/XDtnX1uORTeAB3sWH/kZVvG2VR6s7ATZ2q/Hlr5AVELi42KdsguAUHAb9iCzLaFyGx9Bl56
HTjIgaQduv/Cin60KB9gMHSnKBTifgZ0EIYBygdZLpzUGMSHzEZ8cBXskqFgaLDfUCguahEbKCFtS9hJaL/xCZ/rvrzxzqFrDmZuoOsFYO4DMl+5N+7S6svI
cn4OkmXKSwcEyGZ79AXDTwKskd25DI1bnkR251Ko7O4w5pex6EYZgzf0MkFgDVZZsPYgY/0Qq5yKxNAzEKs8Maws9Ov3FQJmZkBJJ2WBVS0H3tfW3FVxZ0vb
6pkCELkr4y9ZVaqtob+U0r1M+fVg7SsiIVvG+GQlABCyO5ehfsP9yO5cBtYBhJUAhN2UCzAYenEJMUCA9qGDRpCwEKs8EclRnwyFAAwOGvfJETBrRcKW0k5C
qdydItjyldXzJ9R1dUjQZQJQNY+thTdSMOaSLVOEVXaXsOJTVG6vAkM0X/VVYWX3ategdtXvkN2+uBAC5JXTrPSGw88zCD3ZfAgQGzgdZRO+CKdsXMFTaJYW
Y2YQtHT7SB1kluug9tJ184cuz9tajxGA/AWN+vyOGZYT/wdJu0J56YBIWC338IVTCpXZjfSa+9Cw+R9glQ1DgKKQwGA4/L0CgP16kIyhZPi5SI27CDLeD9qr
26eWgFkH0klZrPzqwMucu+HeAYu6SgSoq4x/7CXbv0hW6W/AnhUW8xS5/KzCjL2MoXHLU6hdcRuCxvch7GShsMJg+FAKAWtovx5WYhDKjroSiaFzwq1D7Tfz
Bpi1EtKRICfgoO6qtfMH/q4rRIC6xvh3flE4qTt0UM/QmsOyvPyVByArCQ4yqHn7FtRv+hvIioGEGwqDwWCOGYJ1DhxkkRxxHsonXRPWEQT1ABU70awhBAkr
SdpLX752fuUHFgHqOuNvUNCBAAkqNn7hVMCrXoW9r/8EXvVKCKccgDZVegZDi2pDQEB7NXAqJqLPsTfAqZgA7VW3EAHNEJYWVonsChGgA6zus9Cu8UfxvtsH
9ZseRs2bvwKrDMhKAmzq9A2Gti3SAgf1IBlH+THXIjnifOjc3uZ5gVZEIG+T+/vXyQNZ+TffSMHoS7Z+UToVrRs/CGTFkH7nLtS+fQuICCTjxuU3GDpEg6QL
sI/M+wsBVohVnhDZDufrDAisiFlpYZeeV37Mlduqf5V6tWoeW5sX3rhfCTU6kH3+0RdtnCbjfRex9hk6oH2NP4Hq129C/foHIGJ9TQGPwXCABUU6uwfJ0Rei
4tjrw3qBvAg0eQJMwiaV2TNj/X0jl+xvnYDYr0M9C0iN+sL2o2Wi/z+hNUMrtGn8G/4CEe9v9vQNBhxg7wHWEPH+qN/wF1S/flOhcK5gTyQIWgFas0z0/+eo
L2w/GgtIFQ4SdZ0AMM1dCRrw2fdLpOX+kUj20TpXlO1vxfjdCsCcyzcYPmBEEEC4Fe2IAAmtc0wk+0jL/eOAz75fMnclCGDqOgGYB7lgAamUI2+RTuroqMin
eJMSJN3mxm/ifYOhi5wB1VwEpNtsF41ISOWlA+mkjk458pYFC0hhXufye6JTcf+NFIy5eMfFMlZxscrtbV7hxwGE2wfp1feGMb/bxxi/wXBQRKAP6tc/gPTq
eyM7C4pFwFK5vYGMVVw85uIdF+NGCgo9Bw84CTiPBW4Ej/nczlEiFn8DrGOsvaZWXdE+f/3mf6B6+Y9D98RU9RkMOKjzCYJGVEz5JpLDz21RJ8BMwtEgkdXZ
zOR1v6/cgHnt9xps3wNYCQKIyZa3k3BLWOfQZPwKZCXhVa9CzZu/AgnbFPcYDAe/NTlI2Kh581fwqldFtTWq4AewzoGEW0K2vB0gDm34QEKA/JbfxTuulm75
bO3VBkA+7mdA2OAgg72v/xisMoBwTLbfYDgUuwPCAavI9oJM09H50KSl9moD6ZbPHn3xjquxgFR7oUAb6sACDB7+hZ0DXNtdCUIZa4+aVn8NsktRvfzHqN/0
MIRTYSr8DIZDXDGovWokR5yPiinfBPt1RY1FmEk4DEZtzs9N3HxP5Y5wjsa+oUDrHsBcEIjYlvwT4SQrtPJ0M9ffLkXjlidRv+lvYW2/MX6D4RA7AgGEU476
TX9D45YnQXZps1BAK08LJ1lhS/4JiBhzW1/sRVsFPyMu2TVeyMSnVK5GRz38Cu6Hyu5B7YrbIKy4SfoZDN0mAhrCiqN2xW1Q2T3NwnAikipXo4VMfGrEJbvG
t1Ug1GYOwCa+maTjArqp9pA1SMZRt+b3CBrfN3G/wdAD8gFB4/uoW/P76LyNLgrvNZN0XJv45s7lAKLuo6Mv3V1l2cnntF+vkD8wxBpkxeGnN2LnC1e0MvDA
YDB0pzdQeertsFMjw8Rgk30qYSdl4Nd/ZP1d/RYWT+baxwOYOxcAiIn15URW1KC0uV7Urroj7FhiBMBgQI+pDVBZ1K66Y581nZmZyAKxvhwgDm28tRBgHosF
F0KPvXT3BCFjn1BeLRdif9YgO4nsrmXI7lhcaONtMBh6xupPdhLZHYuR3bWsmX0SkVReLQsZ+8TYS3dPWHAhdHEuoPAvVeEwTgbUZcIujTFr1XJ4R/26+03I
bzD04JRAaKPNFmdi1krYpTFAXQYQVxXZPRUm+YB4zMXb+gvpvg0S/Vn70VTESF12LsXuJV8z5b4GQw8vE+437eeIVU4NB4+Ercg5rNTVu7TKTVp39+BdeZsX
YZefMNFH5HxUOOWVzfb9wSAQGt97Mhq7TeZGGww9dYCpDtD43pNh3U/BXc/XBZRXEjkfLbZ5AQALAR2+Tf0764Cb5ngwIFz4DVuQ3flyOLHHrP4GQw+uC0gg
u/Nl+A1bAOEW1wUgtG3178U2LwAWuJH0qC+8NxbknsZBXVNuICo0yLz/QlRoYJt9f4OhR9cF2FDZPci8/0LLQj3BQR1A7mmjvvDe2PCEIAtRNS80dlvGZwo7
GddaNbn/JKH9emS2PB1O5jWn/QyGXnBa0EFmy9PQfn3RcBEirZUWdjJuy/jMKAwQYuHKBRztF/47s2oa4xdV/Xk1q+Cl14GsGCKvwWAwoAd3FbZi8NLr4NWs
alYdSERgVmDmMAxYuYAFFlyojriypoKBGawam9x/MEhYyO1+Haxy+9U/1GAwdCcCrHLI7X4dYfMubgoDVCMYmHHElTUVWHChCt1/z58snJIUK78o+y+gVRa5
3ctbfojBYOjhuYBw8V4OrbJFizcRK18LpyRle/7kwmpPoFNJusQFH58B6UA1boefXgeSMRP/Gwy9KQ8gY/DT66AatwOy6dAeA5qkSwQ6tSjbj6msFYjyp/7C
RIKfXgftpaNEghEAg6HX7AaQhPbS4QJelMAnArFWAGMqAIjjL9+aAPSEMM5HU/EPEXJ73gKzNsU/BgN6YVEQa+T2vBUl9rmpNFjlAOgJx1++NSGqAzGKhDWI
lYemI34EVh782nUgs/obDL0zD0ASfu06RLZdqBdm5YGENag6EKMEwRpF0o6BFTcVE1jQfh1UZhtImm6/BkPvzAPYUJlt0H4dUJzIZ8Uk7RjBGiWEwAkkLICa
EoAkbASZnVBeOuo5bgTAYOh9eQALyksjyOwM2/YXxolBk7AgBE4QYCppFuNzVAHoVYfTSE3jD4OhV58ODIeHyBbrOAFMJUKzns46CA/9FWIHgaBus0kAGgyH
QSIwqNsczfEtRPnEOoBmPV1QqyV+BO03mJN/BsNhcEJQ+w2tLuQECAFCWWToVJxA4KDBrP4Gw+HgBQQNLRP5BNYAoUwQyfGscmg6BURgDuDXrm/uNhgMhl64
FSjg164Hc1EzHyJilQORHC/adPNN8s9gOGySgW02EDF3x2DAh/jcoMFgMAJgMBiMABgMBiMABoPBCIDBYDACYDAYjAAYDAYjAAaDwQiAwWAwAmAwGIwAGAwG
IwAGg8EIgMFgMAJgMBiMABgMBiMABoPBCIDBYDACYDAYjAAYDAYjAAaDwQiAwWAwAmAwGIwAGAwGIwAGg+FgYR3qv1AKARB1fsZ5N8PM0Lp3jUcjougW0763
msO7ytGsOObDd/SbEKLTj5rWfFjfix4jAOn6BkDpzj7J4Tgz7qY5pQxYtoVYzO3RDwcRQUT3SimNIAgQBApa60i8im4ghSIspYSUErYto3mQXHgdDhABDQ2N
0Eo3PUOtz84EGHBjLmzb+tCJgHUoH1KlNK68eC6GDR2AIFBN80jbeH9tug7pukYIceitX2uG69pY+c4GvLD4X3Acu8c9HEKEEZzn+8jlPEAzEiVxVPbvg759
ylGeKsWQwf1RWpJAfWMWREA63YDtO3ejprYOe6trsWt3NVgzhBRwXRe2LXul19PSppXS+MS5szFkYP/oWWvj98wMx7bx3EvL8M7qjXBc50MlAtahdqevuPgC
TJ40rtfcoFvuuB9PP/cyYjEXSqmeY/jMqG9ohCDC0CEDcMxR43DuWadg3JjhGDF0MAYN6g9bSlAr4hkECg2ZDN7bsh0rV2/EWyvX4sXFy7Fq7Ubs3LEHtmMj
HnPBALTWvS788f0AQwZV4o7/+Q76VKQ69XO33nk/rvn6TxCLu1DKCMDBCwHqGqCUgtK6sIK1reTU+XRBF6OUgpQS2Vyux6349Q2NcGwLVdOPxxc//wmcOv14
DB1c2eYKF86Gp4JrbFkSZaVJlE0Yg0kTxuDC8+cAAN5ZuwmPP7MYd933MFa8sx5SCCQScWite82qKAQhl8uhaubx6FORgh8EYd6pHU9PCMKZp01H33590NiY
AZHoEfmnwzMJKMP4k4g6FAB0c/IvTCJRz/hFSYmGxgw0M86ZMxNfufqzOHXacbAsWZSs1FECkAoJwDA3QPumVgsxf9Pv5cixI3Dk2BH4wn+ci78/vhC33bUA
Ly99A24iBtexoVTP9waYASklPnrGTDADgkS7z1noTDFGDh+Ck0+YhEeeeBGlpSUfGi/AbAP2iow+obamFpMnjcOCu2/CP/70K5x2yomwLAmlwtWZiCClLIhW
e7pF+cShEJEgi8JqqJRCeVkpPvfJj+Gpv/4WN//sBgys7It0uh6WlD3+XuU8DyOOGIJTpk0JBbAT+SOtGVIKnDNnJkwdgKHHIKVAECj4vo9rrvwMnvrrbfi3
c08LQ5QoNpey67wUIUIRYWYopZEsieOayz+FRx/4NWZXTUVtuq7Iw+iZ7r+X83DKtGNR2a9PwSPqjHAAwOxTT0LfvuXwA9VN205GAAwF45fIZLKIx1zcd/sP
cfNPrkdFeQpKhbsn8iCGT6E3IcDMCJTCxPEj8eiCW/Cj712DbNaD1rpbdmY6s20rhMBHzzhlv7Y0hQi3QceMGoYTjp2IXCbXM7+fEYAPz8rf2JjB4EGVeOi+
X2DueXOglAIzQx5CN5yIYEkJrTVsy8I3r7sEt/78BiiloVTPEoHQ/fdxxLDBmD518n7nmMJkYBgGhJ6DCQEM3bTyNzRkcOS4kXjqr7dh1szjEQSqkDjtzt2H
QClc/vl/w+9u/i6UUvD9oMeEA2H2P3T/Bw/sD615v64t/9bTZ01Fv3594PvqQyECVk++uKbtJ+qGbUANgMJttENYJp3JZjF4UCXun/8TjB11BAKlCpn+/fSG
wYUqwKZNLSpKLB6INxAohYsu/CiyWQ9f/97/IAhUD8r+C3zsjFOi/9YA5H6JHDPjyLEjMOWY8Xh64VIkSxLR5xgPoNtWnrBkVRzyl+PYkFIg7jrAIRABIoLn
+UglS/DA3T/FxPGjoJTa78y70hpKa1C0KgoRboPJ6JXfJcgn+va30EdEP/vFz30Cp04/DplM9qDmI/bn3g0fNghVM45v5rXsb/UnEeGs2dPBShsPoLtZ9q8V
2LZ9Fyzr0Ndoa63hug5Wr9sEechqxBm/+cW3cPIJR4cr/34Yv1IaQoqCMSqlsWHzVuzavRdBoAordd8+ZThi6EBUlKcgJRW+a2eMRikNKQWyOQ/XXP9TPPXc
y0gk4oUdie4u/pl20mQMqOwbJSnFAZ0fAIAzTpuGvn3LkcnmQsEzAnDoi3CICD/65Xw8/NDjcEqT3fKQEcKquVjMPaglsVJKpGvT+O43rsCF589BEHTe7c8L
U34v/5EnX8LTC5fiteUrsW7jFuytqQ1PALIGM1BSEsfQwZUY0L8vqmYcj0987DRMmjC6IARthQd5Qdq6bSc+f9X38MzzLyOZTPaICkFmQAqJc+bMKPz3gXqc
zIyJ40fhuMkT8MzCpSgpSYC1NgLQHSTiLkQijkQ81m2rzME+ISdEmPE/fspRuP6az0NrXTDmzqz6xYZ/y+1/wjMvLkPg+ZCWhO3YsC2rIGYA4Hk+Vq/bjBXv
bMAzz72MW+74M06fdRK+/uUvYMrR45uVxxaXRVtS4tXlK3Hxf34fb69Yi7LyVI+I/4kInu9j6NABmDXzhIJH8EE8Pyklzp4zA089u+SwDwN6eBKQoyOtutcd
Sun0d2SG6zr4+Q+uQzKZ6HTxSt74t2zbiSuu+yGefHZJWLyTTIDisX2O93KR4MQcB3DDlb6hMYM/LXgcjz61CFdeMhff+solKE2WFK4jv/X40D+fxZeu+2/s
ra5FWXlpj0n+CUHIZXOYeXKY/WfNrR6A2h9BAYDTTjkR5RVl8DwvqhMwSUDDwdjyq6vH+R+dhVkzT4j21kWnjf/5l17FaeddjkefeAHxeAylkYAopdo8wMPM
0NG5AaUUhBBIlZXC9wP85Jfzcfr5V2Lj5q2F6xBC4Je3/gGfuvQG1NU3oqQk3mOMP+/uCyFwTpT9/6C7NkIIMIBJE0bjuMnjkc3mosNBRgAM6PoTh6WpJL58
xaejvEdnTykK/P2xhfj4f1yHjZu3oaw8FRr0AXhJ4W5AKARl5aV45bW3cf5nvoKNm7dBKY1rv/kzfPXbv4DrOLBt2aMOBIVHf30MHTIQp5x8bPhnXVCcpFUY
Bkw9/mhopXts6fNhHwIc7tV+dXUNOPesKpw4ZWKnsvD5+PTZF5bhoi99B37gIxGPdcmKzMwIAoWysiTeXLEG/3HZN1FelsQTTy1CaVlpj2wSIoiQzXo4dtI4
DBsyMDzB2QXGmv+Ij515Cn712z8etuGnEYBurlsHCBecOzvqlqTaLfPVWoOEwLqN7+Hiq+chk/UQjzld3qQkCBRKS5P415uroJRGqry05x4DpvBGzq46qehU
H3Vqh6ndj428iGOPHo9jJo7Dq6+vRCLu9uouSSYE6GHHVj3fx7ChA3DaqSd2vnCFGTd8/2a8++42JOLuQTNMrTViroOSRLzHGj9RKFYVFWWYXTW12crdmSRf
R41olNJIxGM4dfpxUD2o5NkIwGHRrZaQzeYwY+qxGDpkQIeZ/3xhyz8efwF/f2whSssOfhY+vwPTc0VUIJv1cNwxR2LCuBGFZGB79xAAHn3qJWx6d1unOyKf
e+YpiMVjh+XqbwSgm5ewfNlqR89h3mP46f/eE3a5NYCIoIMA58yZASEEtFadWvn/97f/h6Wvvl0QuTYNIwoljp8yEUcdOQrZbK5Hd7AyAtCL0JoRcx0cdeRo
NKvSaSv2J8Jry1fhzbfXIJ6IHdZJqc6G/kEQoE+/Csw5bVqHrn0+7n9vy3YsWvoGnl/0aochQ3EYcPqsqQh8/7AsCjIC0A0rVxAo9Kkow8DKvoWHraNS32de
eAX1dQ2H5Sq03/dQCGSzORw/+UhMOnJ0oX9je4ILAE+/8Aoaauvw0suvozZdXyj97YgzT5sONxYzScDukPp8bXpXv7pXAAIMrOyLIYP6d7h3LaVEECg89vQi
SNs+7I+ndtr9VxrnzJkZ/nsHHhFFHX8eefJFCMfG+o3vYdHS1zsOAyJROfG4iRg/djhyOe+w6xTUowUgCBQ4aiGe70LTFa98lVx3CYHSGmWpJOLxGJjbjgDy
q9Ou3dV4f8duWJbEh3B61b7uvwqz//na/47cf0GEze+9jyWvvIl4PIZMJotHnnyp4zCAwhAsWZLAnFknw895h91ugNVTFR4A/vu7V+MrV3826k+HLiod1bAs
GytWrcd/ffOmcGrMIewCTwgbdcRiblFBALVZ5koE1KTrkPkQ9anr0P1vaMTU4yfh6IljwECH7r+UhGdfWIb3t+9CKpWE4zh47sVXUZOuR3kq2e5ikH/uzp4z
A7+564HDLgzo0YVA40YPB0YfrD77ontmP0TFK4lErAPzb/q/e2vS4RQg8eEZWNGR+3/madMgpeywgCofIjz29EvRsWiG49jYsGkLXl72Js6aPb3dAqK86J58
wtEYO+oIrFyzEXHXOaSdoj60IUD+0EpXvoIggNYajZlctw/66CyNjRnkPP+wPpXW6fApCFBekcKZncj+aw6PNW99fxcWL3sLbswtHHXOZbJ47KlFnQgDQgEp
ScTxkVNOQOB5oMMoEduzW4JRU0urrn9Rt5YA5wWoM1dRlkoWSlGJPswFVAKZnIdjJ43HpAmjO3T/OXLXn39pGbZv31WY/svMsGMOnn1xWad2A5rCgJlwXfew
ahBi9pS6KZOVy3mdPpUyaEB/VBQacNCHuXYKWimcOXsaLMvqsCiKonHp/3zixWan+rQOJwJv3LwVq9Zs7LAqML9YTDvxGIwdMxzZw2g3wAhANzgA+S5A4fYV
tZ8uiDwA9zCKOz/IyO/y8hTOnD2tQ9c9Xxuwt6YWL7/2duT+6xa9GBrwyJMvdigA+bxDqrQEs089KdoNEEYADAcmAZaU2LWnGrv31oCo7YePiMCaUZpM4Lhj
joTv+x/anQASAplsDscePR5HT+hc9h8Alix7Ezu274bTorErM8NybDz13FI0ZrIdhwHRP+d85GTYMeewqcY0AtANPQZt28K27buxZdvODlcfzaHres6cmV1y
1r1Xu/9BgLNmT++0+w8Ajz65CLlsbp/EXb7r84p31mPFO+sL7c86CgNmTJ2McWOGI+f5h0VNgBGAbmlhRWjMZLFx09YODwPlV7mqGcdh4IB+PWoaz6F2/1Pl
KXzklBM77f7X1NbjuReXwWmjq7OUEvXpOjz65KLOhQGaUV5WiilHHwnfOzy8MfFhXom78yir8ny8sORfndv31hrDhgzEpy84C5mGTLcP4uiW4p+ch7Ejh2HK
MeM77J8QVnoCi5e9gU3vboPr2G32R5S2jcefXRxus0aTkTt6Zj525imh8bMJAXotliW7pH/cgYqPtC28unxlmFHuoA143j297qrPYtSoYch53iEJB3qKo0EE
KD/AqdOPg21ZHdf+E4EIePSJF+Hlcm3u22utEYu5WLFyHd54a3VYpdmJMKBq+nEYccSQwyIM6NGDQW786e14/qVXw840XVaCyYXz9fkxV4f6SddaIxaP4fW3
VuNfb6zC9JMmtzvNJmwZpjF4UH9cd9VncM1XfwynogxQ6uCVYjNHpcjU7cM/mBlOzMHZp3c8+KPJ/a/DMy8ug+22n7CTUiJdXYvHn1mMk46f1HEYwIyBA/rh
xOMmYsNDW+C6NpRiIwAHg9ffWo3nn3oJ1kGYDCSI4LpOtym4FALpdD0efuR5TD9pcocVflIKKKVx5SUXYvXazfj1HX8+KP358yEHA7AtC9lcDjHH6bbBLIII
2ZyH8WNG4OQTj+mE+x+W9b708utYt/49xONOu/X7zAzp2Hj8mcX41lcu7XAiE2sNFgIfO/NU3P/QkyYEOJjE4y5EsgTJkkSXvxKJeLe6b1prODEXf3vseeze
UxOV+XKHrcSEEPjZ/7sW53/sNNTurg5DmS76HvmtsGzOwy9/+BU8cPdPkSpNoiGT3e8hpV0Z//tZD7OrTirMPejoBB8APPLki1ETD+rQoN2Yi1WrN+KNFWua
tQ9r6x4RET5yygkYNnRArw8DRG+aDNTVr+52a2MxF2tWb8R99z/SuXPtFJ5bjMVc3H3r93HBBWehtqYumt4jPvDZhJznIZvzcPNPr8eXLv53nHnaNDz10G9w
5NgRqE3XwbKsbhFKNx7r1Ny/vPtfm67HSy+/DtuxC+XA7e3vW1KiproWTzyzuMO/I1+bMWRQJWaePAW5bO+uCjTbgN0qcKEXcNv8Bdi1uxrUiQ41+Zi8vKwU
D977M/zgO1dDKYW6qFuQjFaozrr7UoYeRG1tHQb074v75/8EV196IZTSCJTCsUePxxN/+Q3OPbsKtXuqC+8/VO5/Ludh7KhhOPmEYzqc+5d39Ze++hbWrn+3
09WTzAxhW3js6cXwgyA8ft7uIbVQqM8+fUavTwKKnt499+AdBurc62D+gvNewNp1m3HTzfdAdMILKBYBZsZ3vnYZHrn/Fpw+62Rksjmk6xsLA0YLr+i7SNH0
Z0IIeJ6PdG0dcp6Piz97HhY9Ph8XnDu78PNWdNx2yKD++NPvfoyrvvRppNP10UpLh8b9z3k4reokpEpLoDo5pefRp8Lin85eo9Ya8ZiLN95egzfeXlsIDdq7
LgComnE8Bg/qD8/rvbUZPToJmMnkoOsbUU/UPUkoDrcLXdc+aMdwtVYoSSZw2/wHce7ZVTh12nHNpv521DRFKY3TTj0Rp516Iv75xIu49c778a833sGu3Xub
3N9oW4zD5QsgwLIsjBoxFB855URceP6cwnyClufrpZThcdiSOG792Q0YNmQgbvzpb6EUYNv2QQ2lmDXsmIPTZ53cua1VGbr/z774CmzX3q/mHVIKpGvq8fjT
i3DCsRPaL86KioKOGDoQ00+ajAcffhJOKtkrdwN6tAAcNWE0ds2aipKSrtwG7PzqbFkS27fvxpr170btuPigDbfMZnP40nX/jWf+djsGDui3z4ju9h7cfOfg
j515Cj525il4Z+0mvLViLZYtX4FN770P3/MLyaphQwZg/NgROHLsCJx03CT07VNWODtPkcG3lRzUzLjh2i9g5PDBuPKrP0I63YDEQepSTETI5XyMGTkMM6dO
7pT7LyVhybI3sWbdZsRcZ78EgBkQlsAzL7yCG669uEMBDnszSpwzZwb+8rene21RUI9uCfbDb1/djUk6DSKB/739T7j2GzchVVa67xguIhDa7tLDoS/ZORc0
HsOqdzbgyzfchPvv+imApn34zmTv896AEIQjIwOfe/6cTv3dnZlMREQQCEeYffITZ2DMyKG4+OrvY836dwvn7FtWO3Zcidl+Q04vl8Npp56EivIUtNLtFkwV
Z/9z2Rxc1wXQ+S1S1hrxWFibsXL1Bhxz1Nh2azPyf37aqSdhwIB+qK5Jd7xIkGj37CdD41B3fDFJwHZWFGaG5/lt/8KCHIJcGsqrR5Db96X9DPZnUnCqrBQP
PvwUvvPftxZW3f3xOqQUhZp1FTVTDXc8uPBZxQ1W81nzzrYaJ8rnH4CJR45GqjQJpVQr23IM5TW0ek/yL9ZBu0ehdbQ999EzZjY7jdde9j9d34CFi/4F23H2
u2kHA5CWRE1NGo8/3cndAGYMHVyJqSdMQi7Xcc5B+42t3ovw+UmDg9wh7/dghoN2WFJKrVoCKw+p4dOQ6D8OOsg1ryZkgKQFr247ata/0Ok+fkoppEqT+PEv
50MKgR98+6rCCr0/SabwQWx9315+gGSV0hpSCNTVN2DuF67HoqXLQxEoGBsBrCEsF/0mfhzCjoWGSM0tTUgbtZsWI7N3A0ja+1gaEcHzfIweORTTTuxc9l8I
wsvL3sKadZsPuHdCXkgef2Yxrrv6Mx3WPoRhh8A5c2bib4881+GRpj7jz4ZTWglWQYt7whCWi4btK1C35TWQ5XbKczQC0G2n0wRU4KFi7Ecw8PhPIGhUICGb
hQ/SFahe9zKq1z4LklanXTvNGqWlCfzw578DM+OH37m62XzA7iKfHKyuSePTX/wWnnh6URQW6RYrKYMsF0OmXwG7pAIcNC+1ZtawYgJr/74DDTvfgSUdcAuB
FILg5TxUzTge5WWlHX730DMBHnt6EXLZLFw3dUBTk8OzATH8681VWLFqPY49enz7JdqRKM2pmooBlf1Qk66D1eqBIgJYoXLyBSgbMQUqp5uFSKwV7BKJrS//
CbWbFsOyY4csEjAhwAeQAR3kEOQ0Aq9h31dO71cIUJyMYgZKS5P48f/Mx0Vf+g4aGjIQQkApdcibgjJzwfg3vbcNH/vUf+HxpxehrCzVzuRgju5Bts17w8pv
v2eCa+OcOTM7XfxTV9+IZ194BdYBuP8tD4nV1tThsUJRELe7G8DMGD5sEGZMnYxcJtd+k1Kvsd3npTtCACMAH/CYGpFo/SUEcIBto8J4PRxI8Yc//xNnzb0a
K1dviIpwcEi2RPOGny8WevzpRZhz/pVY8sobKEuVIlCqwyPPRLLN+9PWg57P/o8eMRQzpx7b6eKfl5e9idVro+z/B1BJZoaQAs8ufCVKqnYcBpAgzJl1cgct
3qMkYDsvdEMtgREA9NzGIUprlJWlsGjpGzj9/Ctx531/he8HkCLc+ssn8g6m4VfXpnHDjTfj/M9+Fe9u2Y7S0mSHxv9Bi7+8nIePnHIiKipSHY5Oz1vcI0+9
tF/FP+2HAS5ee+MdrFy9oTAdqKMdq9lVJ2HQwH7wgt5VFGQEoIcTKIXSZAJ7a2rxpev+G7POvRxPPLskrOyLsv7F484O3Og1VGRsUko0ZrK46w8P45SzL8VP
f3UPbNuC6zoHFFvvd8s0x8acj5zcsfsPhhQCDY0ZvLDoNViO1SUhkmVJVFfX4IlnF3e4E5M/xDVqxBAcdeRoeLnedTjI6o5DMMWvjlbB7qqwyK887V8jh9la
1gAX7wLk/4y7KAGnYVsWHNvGkmVv4BOf/Sou+Php+OyF52DWjBPguk6z+xu6xaFD2vJZ5CKromjuQmj04Rv3Vqfx54eewO///E8sfe0t2JaFVCoZ5R94P5MZ
0X1AK/emjdXU8wIMGtgfM6ZOLrj3ba3A+QTd0tfexsrVGxFz3S4pSgrrLwSee+FVfO0/PwdEW6utP4tUyJHMrjoJTz+zGESJTtwTHLTnpUcLgGVZhVWmcx1p
qNuGUACA3c75cBI2hC0g/FiY6S/KdAtLhFtcXSRgecEsLUlAaY0/PPAo/vzQE5h63NH4+DlVmHHSZEyaOAZlqWSbY67aMqLtO3bjtTfewePPLMZzLy7DqtUb
IS2JVGlJISTY7/tnuxC2CyYLEM13AYTden4k7/7PmDoZlf36tGiO3vbv6LGnFiGXycJ1S7ukHJeZ4boOXn97NTa/9z6GDxvU7rUIEf7uzz9nFn7x6/vQkMlC
kthnd4Os8HlhjjffBVABhJ1/Xg5zAdi7txZ79tbAD4K2t3aiCri6+gbUN2S6ZSSW1gqxWCxs3S1ajg8Nuwr5dTvRsGMDVLahWdup8HSZC69uO0hYXerF5BOA
qdISsGYsefVNLHp5ORIlcYweORSjRw7DsUePx7jRR6AkEUf/fhVIRBNxhQyz5bt2VaMmXYc16zZj6WtvY9v2XXhv6w4o34ftOkilSsIchDrA1ZQ1MrvXwYvt
DrsWUcsGHDFov3GfasF8w9SJ40dhzfrNyGa9DktytWa89PJyyFaqET9o5+b3d+zGgoefwsfPmYVsNtf2tXBUG8IaQwZXYsU7G2C5TtEzywBJeLXb0LBjLbTf
fLeAtYZVVwKvflf4HB3Ch53GXrqLW/7yyEpg95KvIbtzKchOoiuLEirKU3BsK3Sp2s3tELKeB6+7Gi5ED6NSCplsa9s7DBJOtP/Pbc31hFbeQf2Fhi58uJJn
cz4CPyiMFbYsiUQiDtu24PtBOBMv5yOTzQJaA0QQUobhhWOHB4Y0d8EAEoKwnPaNRQdRNeC+Sb14LAYpqMNa/nwPhUw2d1B7R3Y2tCAi5Dyv9c7NRBDSafee
hffE7zqvlwTYr0escir6Tfs5OGjcx/M65B7A7j3VnbYHIcJKPO6mQCDfm7B1ASKw9sCqeztrFj+Y8ZgDirmFm5V334MoMx0E4YGZVLIkui6O6g64iw/0MLSf
7cSUZGpVIBoaGjt0/1uWJx+0JGygkPbqO/kEtvO88Ae4J4dbDgCHTftw6sDA+ZCfX2j5d1L+/DqH+9XMgDoUZaYd1kBwu2ca9scQDnbTUrkf7dDaPwxEHXwv
/nDsAuCwm/bXw68uf8+5d9yX7tz9OfjPLJs6AIPBYATAYDAYATAYDEYADAaDEQCDwWAEwGAwGAEwGAxGAAwGgxEAg8FgBMBgMBgBMBgMRgAMBoMRAIPBYATA
YDAYATAYDEYADAaDEQCDwWAEwGAwGAEwGAxGAAwGgxEAg+HDjGVuAbpwWjgVhkV2NNQi//58D/nOzEoM3980dCT8mbZnKqCNUdptfXb+789PYuKiGYKdvbbO
f280jcvb7+99OHaXNgLQu10pQchkPQTZHKRjIxGPtTthRwiBIAiQacwAICRK4uHY73Z+Juf5TQM8GLBtq9VxVVozsjlvH+N1bKvVcWxaawRKw7HDxyGTyYGE
gOuEE5w834dt2W2OQCACfN9HoDRcx+5wUEfhe0TTl/LDTdsyaj8IEASqoBhCCDiObR46IwA9Zu1HY2MWR00YjROmHIWV76zHq8tXRuO2qNUVrTGTRZ+KFM49
qwqBCvDcC6+ivqERruu0aghCCIwbfQQS8Vg0d4OwZesOVNekmxk1MyORiGHS8NGh8fh+YSDrpne3ob4xA1F0TVprlCZL0K9POd7duh1CEI4+aiyy2Rw2vrsN
iVgMI44YjC3bdrQ6K5AAKMUYOmQA+pSXYe2Gd9sd5yYEYczIoUiWJCAEIV3XgPWbtkAKASnEPl3ztWYMquyLfv0qAABShPMNN7/3vnnsjAD0hJVfoKEhg8s+
dz6+8V8X4/U338HXr/kc/vnEC/j2D34N13WaucVCELKZHE467ijcfeuNeH/7Lti2he9/40v4zOXfxuo1G+HGmn6GiOAHAfqVlWLBPTfBkhKNmSwcx8a3f3gr
/vbIcygpSUSjsgmZjIcJ40bijl99B7ZtobJfH+zeWwPP83H113+Ml199G4m4C6058lp8HDdqGG79+Tcx+7wrMHb0EVhwz014b+sOnD33GhwzaSx++v0v46wL
rkYQqGaDWokApRmJhIvbfv4tTJo4Bt/70W24896HkCpLNhMMonDOYkmiBPf+5v+hoiKFmto69ClP4flFr+HL37ipMAKOiyYENTY04NorP4NPfuJMbN2+EyWJ
OJa88iau/vqPIaU0oYARgO5Faw035uC6qz6LH/zsDtzzm9sw5dTZWPjPO/HHBY/hrZXrCgbXNE9e48YbvoQXFv8Ll//n9yFsCw/+/uf49lcvxacu/gZiMbf5
BBmOxmUx45OX3oC3V65DSSIGzUA8HiuEBVozXMfB2g3v4Yx/uwr9+pbjod//Apdf+0OseGc9WGvEigSJGbAtC+9u3YF43EVFeQqTJozB8jdXI5GI4YihAzBq
xFBkMjnU1TciFnObGRyRQDbbiBknTUY8HsM9//d3nP/Rj+Cu3/+11dwER0IQj7v46rd/iWeeX4oJR47CYwt+jfv+/AgWLn4NyZIEuGhOISuFfn0rcO+f/oEb
vvsLlPfrE00RFsb4zS5Az0j8+Z6P15avxBUXX4C5n/8CGhqz+Pinr8Wu3dWwLdksmaaUQqosiYED+uEfj78AWBJaaTz6xIsYccQg2K7Tah6Ao5Hpx0+egFOn
H4cTj5sEq7UVkMIR4tU1dUjXNSBQAerqG1BdU9cURxd9qJQS1TVp1NU1YPDA/hg/ZjiWLV+BPXtqMHL4EAwe2B+bNm9DkPP2SSwSETjnYXbVSdi4eSv+78HH
MWbUMAwZOgCe33YYoJRGur4BDXtrIITA5vfex57qmja+D8H3fQwbOgCnTD8eM0+egkED+kIp1T1To40HYGiJbVu46us/wVev/iyuuOTfMXL4ENz9x7/j5Vff
gmXtO7deCAEhCCWJWBi/E+DGXBAIovVBxNBaIx6P4b++9Gk0NGbQ0JDBF6/9AbZua4Rt281X5mistWVJEBEsKQr/Xvw+BiBlmL/YvbcW48eOwOBB/fHKIytQ
mizBxPGjUNmvAlu37wzHibcYbKm1hh2P4cQpE/HwI89j1Yq1aGzM4oTJE/HwP5+Fm7KhWlwXR6Jz6003YMfXduOYSePx27sfxFsr16E0WbLvlGIKR5p/9IxT
MHTIQJSVluD2e/6C2+9+cJ/vbTACcOhX/yBA/77l+N71V+Br3/0l5n3nl5h04jF48i+3Yvmb7+CRJ15EaWn0YEfjxn0/gNYa2ZwH3ZgBdDiem5mhtIbdiu8s
pUC6vgFfuGoe3lqxFvG4C6V0qwJTvK2oNbe7bUYkoHI+1m14FxPGj0SqNIk16zajojyFqSdMQiIew1sr1wJCNAtL8t9j0KBKHHXkaBwxdBA++Yk5OHLscEyf
egwe/sczrQ7CJQKCIMAd9z6EpUuW44STJuOqS+fif3/7f6hvaNw3rtcaiUQMv73nQXzvGz+D279PQQy7dqS5EQAD9n/SqyUlamrrMXPqsfjBt67Czbf+AQP6
94Hnh663KDIcjrLY6XQ9Xnt9Fb72nxdh9dpNcGwbV106F48/sxiB50PEYs1WzrzBxWMxEAhKa3An99vjcbfVmoCWrNuwBRd/5uNozGTx3tbtGDigL66+7EKA
gd/c+QCEYzeL64Ug5BozOPv06aiurcM11/8UOc/HWbOn4eNnzcIPyu6EUhpEzYcTh9cUw8rVG/Cvxa/CSsRQkohHht/WSHmJEcMGY+JxR6GiXwVqauuw8d1t
MAGAEYBuHhsduvOZTBafu+q7+MUPvoI/3/szuK6Dm2//Exa/8iYSiVizXQDNjFg8hm//8Fb8z4++hv/73Y8AEJa+9jZ+/Mv5SCQS++YACPB9hRWr1iHneZBR
2NDupGkCgkBhxar1yGS9NuNlZoZwbbz+9moIIbB63WY0NGawcvUG1NTWgZmxftMWOHZzT4MZEFLgiKEDcf9DT+KZx54HYjG8+977OOHYiRg2ZADWrn832uPn
oi1DjVWrN0ApBZkqBRh4+531UUzfyv21LaxavRFzzzsdd/x6HhKJGF7910pc9+1fmAewK7zYsZfuav4YsQZZCexe8jVkdy4F2UmAjavV0UqbzeYgpEDfijI0
ZrJI1zUU9uzbCh18L0C/vuXQWmPP3lq4Maf1RFgr1Xr7c22d+RkGQwpZcKsZKNQLaM2tFwFR6NEESkMKERq4Dld9ImqzKjB/Tfltv46uMV9hWYgpolDJ0NEv
X4D9esQqp6LftJ+Dg0aAhPEAut4TYMTjLpiB6po6CEFIRnvzbb3ftiw4to10fQMIQDKZ6LAc+EASXp39GQI1u15CcSlwm6oBpTQENf0sdaJUt/C5nbxGZoZS
3Kz+wGBCAPSsegAuxKth8k13+FAzhzmEfEa9Nwtgsdt+8Dwt85wZAehFxnAw3m8wwBQCGQwGIwAGg8EIgMFgMAJgMBiMABgMBiMABoPBCIDBYDACYDAYjAAY
DAYjAAaDwQiAwWAEwGAwGAEwGAxGAAwGgxEAg8FgBMBgMBgBMBgMRgAMBoMRAIPBYATAYDAYATAYDEYADAaDEQCDwWAEwGAwGAEwGAw9XQCoDQ0wA0ENhsOD
tmyZBASzWk3SLZpRxSCyYJeNBrMuGuFoMBh6FwRmDbtsNIispnnyzEzSBbNaLcCojbwALp7CSFZJBwPoDQZDL1j+Q1tuPlmVQQJg1AoGdGs/JOwStBkeGAyG
XuIEiNCWW1nMGdBCkFhMwgIo/47QbbBKh4NIGC/AYOjNqz8JWKXDm4fzBCZhQZBYLEDc0MzICQArCKcCZCVMMtBg6MXJP7ISEE4FwKpFOo8B4gahNV5lHQCc
3xIksPZhxSshnRTAgUkEGgy9MAEIDiCdFKx4JVj7TXbMEKwDaI1XBSPYwMrPgmTBP4AOIOxSyPhgsPJbJhAMBkOPt38CKx8yPhjCLgV00UJOklj5WUawQVRY
egPr4H2STtGGIYOkA7tsDJiV8QAMhl65Bahgl41BZNuFuICkA9bB+xWW3iBeu2NIIyBWkXSLtgIJzAy379EmEWgw9OIEoNv36KjEp7CIc2jrYtVrdwxpFJG9
LyUhwRxZOhFYe7BTYyCcVJhAMF6AwdCL4n8F4aRgp8aAtVcI45nBJCRAWIr8WQAGv8Aqx4SmRCCUB5kYGH6Aypo8gMHQq+L/LOzUGMjEQEB5hQWcAMEqxwx+
oSAAvmO/ob2GNElbAPmSYA0hY3D7TQFrsxNgMPSq+F8HcPtNgZAxNNX6MZO0hfYa0r5jvxEKwNwH5Lu3lVcTsIhkAk3vzn/IsQhjBlMPYDD0DjRIunD7Hdty
8dYkEyBg0bu3lVdj7gNSVE2cS6HXQA8SyaYzQSTAKgOnfAKc1BhwkDWnhw0G9PwDvhxk4aTGwCmfAFaZQkk/M4NIgogeBICqiXNJLLwxXNp9lXlJ+/UZIWRT
GMAKwk4iPvT0ZokEg8HQg+N/7SE+9HQIOxkl8EPzF0IK7ddnfJV5CQAW3ggtANKYx2LDPcPWgnPPklXaFAaQgA4yiA86FTLWFyiuJjIYDD0v+699yFhfxAed
Ch1kig/0abJKAc49u+GeYWsxjwVAWgBAVX43gOWDJCwqhAEgQOdglwxFrPJk6KDRnBA0GHrwyT8dNCJWeTLskqGAzhUWbGZGaNvywWKbF5EroMI3eY9or2an
kE7RbgCBwUgMOwMkLFMUZDCgBxf/CAuJYWcgLOmhJvdfOkJ7NTuZvUeKbT6/789V89had/fgXczBH4RdRszhG0AC7Ncj1v9ExPqfCPYbjBdgMPTA1Z/9hiI7
rS9K/kGFNh38Yd3dg3dVzWMLIG7WFHQhoAEmQN6p/boskZDNuwQJJMd80qQADIYenAIIbbTZAs1EQmq/LgvIOwGmhUV7+k3vvJH03Acg1t7Vb5VW2b9Kp4yY
eV8vYMD0ZupiMBh6wupfj9iA6a2s/qykU0ZaZf+69q5+q+Y+AIEbSbfaFnzBglAwmMQdzAGIWu77McomXA6SMdMoxGDoSY0/ZAxlEy7fJ0dHRMQcgEncATCF
No425gIsIIV5oPV39X9e+3VPCrtUFjYSSYCDRthl41Ay/Fxovx4gaW6+wdCtq7+E9utRMvxc2GXjwM126lgJu1Rqv+7J9Xf1fx7zQFhAqlODQXymL7PycoCg
gqxE1YGl4z4HKzEI0J6pCzAYunXf34OVGITScZ9rVvUX2qwgVl7OZ/oyOj0Z6EbSmMty0/z+q7Vq/LN0y0UhFxD9hTLWF2VHXdmy0MBgMBzyff8Myo66MirU
84r3/ZV0y4VWjX/eNL//asxlWRz7t+8BLACDmXxFN2ivvrpZXQBJsF+HxNAzkBxxHrRXA5BlfhkGwyE1fgvaq0FyxHlIDD0D7NcVheT5ff/6al/RDWAmLGi9
gKeN5Zs0LoTYfO+A7UrlvivspEC+LqBw3jiD8knXwKmYAA5MPsBgOJRxPwf1cComoHzSNZHrT8W5eiXspFAq993N9w7YjgsRlvzv13DQBaQwl+X6uwfcqnI1
zwinzAK0Kq45JiuOPsd+EyTjJh9gMBzCuJ9kZHtWvMUZHa2EU2apXM0z6+8ecCvmsmyZ+Ov8dOCJYICJfXUF61wDCRfNQoG8Ch1zbdh22JwWNBgOwWk/H+XH
XNuK981MwgXrXAP76gqAKbRhHOB48BtJYy7Eut8PWK/9zDXCLpFAkZqQBe1VIznifKTGXwyd3WPyAQbDwYz7s3uQGn8xkiPOh/aqW9gbKWGXSO1nrln3+wHr
Mbd50c/+C0ChNoCtdXcPuFtlq++Wbh+LwzYjTReV24vU+M8jOfpC6Nxekw8wGA7Gfn9uL5KjL0Rq/OcjO2syfmYdSLePpbLVd6+7e8DdmMdWe65/8SCwTsA0
dy7EC+72WCoWWyKs2NHKS6vovEBUJkAgK4Hq129C/Ya/QLgVRc0IDAbDBzP+aiRHXYCKY68Pi32KTvsxayWdlNRB9q10Njvt1NzA7IIF0PkDPx/MA4hOCy6Y
CN7xh0ENKsh9hlntFcKlaOJgfqAgOGhExbHXIznqAuhcNSBMOGAwfCCE1a7xg1kL4RKz2quC3Gd2/GFQw4KJ4eC/TqYU94Moozj6oo3TZLzvItY+QwcEEtSq
J7D+AYhY3yhvyOaXaTDsT7afCDq7B8nRF7Zh/JohLCZhk8rsmbH+vpFLOsr6H6AH0JQPqJrH1vr7Ri5RQd0VwioREJYGa97HE5j8VZQddVV40RyYvIDBsB8u
PzgAB40oO+oqVEz+alvGr4VVIlRQd8X6+0Yuqepk3H/gHkCeeWzhRgrGXrLzi8JJ3aGDBgUdiGaeADOE2wf1mx5GzZu/AqsMyEpG04YNBkNbmX4O6kEyjvJj
rg2z/bm90Rb7PsYvtZe+fO38yt/lbXL/ewgfCDdSUDWPrbXzK3+nvfTlwiqR+3gCJKBzu5Ecfi4qZ/4adtnYaNtCmnoBg6GV/X2QhPaqYZeNReXMXyM5/Fzo
3O7ovE3bxl91gMaPD1q6VzWPrYXNPIF6htYcTRSNLjgAWUlwkEHN27egftPfQFYMJFyzS2Aw5IvqdA4cZJEccR7KJ10DsuJRkU9RIp1ZQwgSVpKKjX/hARo/
uqJ2t0kEtn+RrNLfgD1LK69oizCcLwBhg2QMjVueQu2K2xA0vh/2LSdhmosYPrSn+cAa2q+HlRiEsqOuRGLonHAWp/ab5c2YtRLSkSAn4KDuqrXzB35g40dX
Fe/nL2TU53fMsJz4P0jaFcpLB0TF+4BRXsAphcrsRnrNfWjY/A+wyoLsZKGzicHwoTB8AOzXg2QMJcPPRWrcRZDxftBeXfN4P1/k46QsVn514GXO3XDvgEVd
YfzoytM7+Qsac8mWKcIqu0tY8Skqt1eBIVDcWowVSDggGYNXuwa1q36H7PbF4cXYJdFoY222DQ2H4baeCHfJ/AYAQGzgdJRN+CKcsnFglY2mb8lil59B0NLt
I3WQWa6D2kvXzR+6vKuMH11+fC/agxx/yapSbQ39pZTuZcqvB2u/eUgADvuYWQkAhOzOZajfcD+yO5eBdQBhJQBhF95nMPTu1T48PauDRpCwEKs8EclRn0Ss
8sTCtnmzRF/k8pOwpbSTUCp3pwi2fGX1/Al1+7vPf2gFAADmPiCx4EIFAOMurb6MLOfnIFmmvHRAgGzuDUQTyOwkwBrZncvQuOVJZHcuhcruLngKeeU0BUWG
3lLAk/dk8yu7jPVDrHIqEkPPCA0/6uRbHBLkV30GlHRSFljVcuB9bc1dFXe2tK2eKwDR2QHMhcACUiMv2zLOptKbhZ04U/v10MoPiEg2lztdCAEIAn7DFmS2
LURm6zPw0uvAQQ4kbZBwovJiMoJg6HkGDwZ0ANYeWPkgy4WTGoP4kNmID66CXTIUDF0IAVr272dmJaRtCTsJ7Tc+4XPdlzfeOXRNuOp3rra/hwhA85AAAMZe
tvcaEs53hOVWqlwNGKyoZXlgFPuTdEEyDu3Xw6teidyeN5Dbsxx+7XoorzYMH0iGOwtCRnETNWtfbjAcFGNvFsYqsFaA9sGsABKQThnsstFw+06B23cynIqJ
EHYSrDJglSvKBRR/UmgL0i2HDnI7WXs/XHtnn1ta2tDB/kYHh3ks8r0Fxn7u3SHkpn7AwGeEjDnaS2smZoJoHgDlY3+SIBkDSQccZBA0boefXofcnrfgp9ch
aNgG7aXBQWP4C2ANkAjFwYiAoYtNpeUzRlYCwknBKhkMOzUGbt+jYafGwEoMDPfxlRdu6UXi0MLcmKE1MZFwUkKrrEfAHzmX/u7a3x+xtdhuDpWk4VB5A6Mu
2TNJCnmTsJyziSwoLw1mHRBh3zLB/I4AiTAnIJyoJ6EH7aehMrugctUI6jZDBw3QQQP89PpQBNiIgKGLuvCwgp0aDWGVQFglsEqHQ7oVkPH+EHYKJB2AOXT/
tRc9t9RK12xmZigiYUknBeYAOvAeU1pdv2F+37cPxarfPQLQIjcAAGOuqJtDzBdBB5+UTpmj/TTCIiICALFvzXBR3E8i9BCEBZAVFh9GhRXF/UoMhq5L6FtN
zxjr8MCODsIVvmDw1IpZMQPQzAwhHSnsFJRX60FY9zPRfetuL32qyfAPTqzfQwSgKCz4PhgUftFRl+yZZFn255nVRdIuHcAcQHv1YFbtiEFeEPIxP3f71zLg
sB+/3fwZo+hRa+15azJ6IimFkwSRBeXX7SCS9wWBf29hxWcmfB90sN39niMAxWEBgLxHMPLS7QMcmTxHszqPWJ0lnFKXWYGDDFj5mgFNBAITgUDG0g09RhkY
DGJmBhMgSNqCrDiIJLRXl2OSjwuSf/NU/aMb7xq4o7Xnv7vTmt3HPBZVz0MsXNhU3TTu8l1HEuLTtA7OB/RMYbl9SMbAOgCrXBhnacWgSDW58F0IZI4bGg6G
mRftO1P0T2YBISmsWXFBwgKrLHSQ2wuIl4SwHmZklqy5o/87+Y+pqmJr4Szo7ljxe6YANN1gqpr1vFw4a1azmzPx0po+iv3JiugUIp4GpvEADSbpuCTsqOYi
KOwesPLMw2o4CIf2nEI2n4QVPW4+whmavA3Eq5lpiWR+UZL9xsq7yvc2X+SeFwufn6XyoW9P29jsWcxjUQWIhSsXcMvqp+Mv50SDqB+l2D6Cg7ppBEqA9XSQ
sBi6lEiONyXEhq4u6WVWqwmiDqwDkFjM4EaySpdI8t8t0ckNr91BjS2rYqsmzqWF6BmrfWv8fxhBuuo7/YhNAAAAAElFTkSuQmCC
'@
# Logo dello sviluppatore, versione chiara per sfondi scuri (PNG in Base64).
$LogoSviluppatoreBase64 = @'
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
'@
# ---------------------------------------------------------------------

$ErrorActionPreference = 'Continue'
$QuestoScript = $PSCommandPath
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$Base            = Join-Path $env:ProgramData 'TurboGaming'
$Script          = Join-Path $Base 'TurboGaming.ps1'
$FileStato       = Join-Path $Base 'stato.json'
$FileGiochi      = Join-Path $Base 'giochi.txt'
$FileChiudi      = Join-Path $Base 'chiudi.txt'
$FileRapp        = Join-Path $Base 'Rapporto_PC.txt'
$FileLog         = Join-Path $Base 'log.txt'
$FileIco         = Join-Path $Base 'logo.ico'
$FilePianoPrec   = Join-Path $Base 'piano_precedente.txt'
$FileNoNotifiche = Join-Path $Base 'notifiche_off.txt'
$NomeTask        = 'TurboGaming'
$ChiaveUninst    = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\TurboGaming'
$Collegamento    = Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs\Turbo Gaming.lnk'
$Conhost         = Join-Path $env:WINDIR 'System32\conhost.exe'

$GUID_ALTE       = '8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c'   # Prestazioni elevate
$GUID_ULTIMATE   = 'e9a42b02-d5df-448d-aa00-03f14749eb61'   # Prestazioni eccellenti
$GUID_BILANCIATO = '381b4222-f694-41f0-9685-ff5bb260df2e'
$RegexGuid       = '[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}'

$ColSfondo  = [System.Drawing.Color]::FromArgb(10, 18, 36)
$ColPannello= [System.Drawing.Color]::FromArgb(22, 34, 62)
$ColTesto   = [System.Drawing.Color]::FromArgb(235, 238, 245)
$ColGrigio  = [System.Drawing.Color]::FromArgb(145, 158, 185)
$ColAccento = [System.Drawing.Color]::FromArgb(37, 99, 235)      # blu E.C.A.
$ColAccentoTesto = [System.Drawing.Color]::FromArgb(110, 160, 255)
$ColVerde   = [System.Drawing.Color]::FromArgb(40, 200, 110)
$ColArancio = [System.Drawing.Color]::FromArgb(245, 160, 40)

# Cartelle dove di solito stanno i giochi (riconoscimento automatico)
$RegexPercorsiGiochi = '(?i)\\steamapps\\common\\|\\Epic Games\\|\\Riot Games\\|\\XboxGames\\|\\GOG Galaxy\\Games\\|\\Ubisoft Game Launcher\\games\\|\\EA Games\\'
# Nomi da NON considerare giochi (launcher, installer, sfondi animati...)
$RegexEscludi = '(?i)launcher|crash|unins|setup|install|helper|update|overlay|service|anticheat|BEService|wallpaper|ui32|redist|dxsetup|reporter'

$GiochiPredefiniti = @'
# TURBO GAMING - lista dei giochi
# Un nome di programma per riga (senza .exe). Le righe con # vengono ignorate.
# I giochi di Steam, Epic, Riot, Xbox, GOG, Ubisoft ed EA vengono riconosciuti
# anche da soli: qui aggiungi solo quelli che non vengono riconosciuti.
# Il nome giusto lo trovi in Gestione attivita' > Dettagli.

# Minecraft Bedrock
Minecraft.Windows
# Minecraft Java (anche i modpack di CurseForge)
javaw
# Altri giochi famosi
RobloxPlayerBeta
FortniteClient-Win64-Shipping
VALORANT-Win64-Shipping
cs2
r5apex
'@

$ChiudiPredefiniti = @'
# TURBO GAMING - programmi da chiudere quando giochi
# Vengono chiusi SOLO mentre giochi e SOLO se girano di nascosto (senza una
# finestra aperta), quindi non perdi mai il lavoro o le schede aperte.
# Alla prossima accensione ripartono normalmente: niente viene disinstallato.
# Non scrivere mai qui: antivirus, Steam, Discord, svchost, System.
# Un nome per riga (senza .exe). Le righe con # vengono ignorate.

OneDrive
PhoneExperienceHost
Widgets
WidgetService
msedge
chrome
MicrosoftEdgeUpdate
GoogleUpdate
jusched
AdobeARM
AdobeCollabSync
CCXProcess
Teams
ms-teams
Cortana
SkypeApp
'@

# Codice per svuotare la RAM "in attesa" (come fa ISLC)
$CodiceMem = @'
using System;
using System.Runtime.InteropServices;
public static class TurboGamingMem {
    [DllImport("ntdll.dll")]
    static extern uint NtSetSystemInformation(int InfoClass, ref int Info, int Length);
    [DllImport("advapi32.dll", SetLastError = true)]
    static extern bool OpenProcessToken(IntPtr h, uint acc, out IntPtr tok);
    [DllImport("advapi32.dll", SetLastError = true, CharSet = CharSet.Unicode)]
    static extern bool LookupPrivilegeValue(string sys, string name, out long luid);
    [StructLayout(LayoutKind.Sequential, Pack = 4)]
    struct TP { public int Count; public long Luid; public int Attr; }
    [DllImport("advapi32.dll", SetLastError = true)]
    static extern bool AdjustTokenPrivileges(IntPtr tok, bool disAll, ref TP st, int len, IntPtr prev, IntPtr relen);
    [DllImport("kernel32.dll")]
    static extern IntPtr GetCurrentProcess();
    [DllImport("kernel32.dll")]
    static extern bool CloseHandle(IntPtr h);

    static bool Abilita(string priv) {
        IntPtr tok;
        if (!OpenProcessToken(GetCurrentProcess(), 0x0020 | 0x0008, out tok)) return false;
        TP tp = new TP();
        tp.Count = 1;
        tp.Attr = 2;
        bool ok = LookupPrivilegeValue(null, priv, out tp.Luid) &&
                  AdjustTokenPrivileges(tok, false, ref tp, 0, IntPtr.Zero, IntPtr.Zero) &&
                  Marshal.GetLastWin32Error() == 0;
        CloseHandle(tok);
        return ok;
    }
    public static uint SvuotaStandby() {
        Abilita("SeProfileSingleProcessPrivilege");
        int comando = 4; // MemoryPurgeStandbyList
        return NtSetSystemInformation(80, ref comando, 4);
    }
}
'@

# ---------------------------------------------------------------------
#  Funzioni di base
# ---------------------------------------------------------------------
function Log([string]$t) {
    try {
        if ((Test-Path $FileLog) -and (Get-Item $FileLog).Length -gt 1MB) { Remove-Item $FileLog -Force }
        Add-Content -Path $FileLog -Value ('{0:dd/MM HH:mm:ss}  {1}' -f (Get-Date), $t) -Encoding UTF8
    } catch {}
}

function Get-RegVal($path, $name) {
    try { return (Get-ItemProperty -Path $path -Name $name -ErrorAction Stop).$name } catch { return $null }
}

function Set-RegVal($path, $name, $value, $type) {
    if (-not (Test-Path $path)) { New-Item -Path $path -Force | Out-Null }
    New-ItemProperty -Path $path -Name $name -Value $value -PropertyType $type -Force | Out-Null
}

function Ripristina-RegVal($path, $name, $old, $type) {
    try {
        if ($null -eq $old) { Remove-ItemProperty -Path $path -Name $name -ErrorAction SilentlyContinue }
        else { Set-RegVal $path $name $old $type }
    } catch {}
}

function Leggi-Stato {
    if (Test-Path $FileStato) {
        try { return (Get-Content $FileStato -Raw -Encoding UTF8 | ConvertFrom-Json) } catch {}
    }
    return $null
}

function Salva-Stato($o) {
    try { $o | ConvertTo-Json -Depth 5 | Set-Content -Path $FileStato -Encoding UTF8 } catch {}
}

function Leggi-Lista($file) {
    if (-not (Test-Path $file)) { return @() }
    return @(Get-Content $file -Encoding UTF8 |
        ForEach-Object { ($_ -replace '#.*$', '').Trim() } |
        Where-Object { $_ } |
        ForEach-Object { $_ -replace '(?i)\.exe$', '' })
}

function E-Admin {
    $p = New-Object System.Security.Principal.WindowsPrincipal([System.Security.Principal.WindowsIdentity]::GetCurrent())
    return $p.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)
}

# Se non sono amministratore mi riapro con i permessi giusti
function Assicura-Admin([string]$modo) {
    if (E-Admin) { return $true }
    try {
        Start-Process -FilePath $Conhost -Verb RunAs -ErrorAction Stop -ArgumentList `
            "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$QuestoScript`" $modo"
    } catch {}
    return $false
}

function Msg($testo, $bottoni = 'OK', $icona = 'Information') {
    $f = New-Object System.Windows.Forms.Form
    $f.TopMost = $true; $f.ShowInTaskbar = $false; $f.Opacity = 0
    $f.StartPosition = 'CenterScreen'; $f.Size = New-Object System.Drawing.Size(1, 1)
    $f.Show(); $f.Activate()
    $r = [System.Windows.Forms.MessageBox]::Show($f, $testo, 'Turbo Gaming',
        [System.Windows.Forms.MessageBoxButtons]$bottoni, [System.Windows.Forms.MessageBoxIcon]$icona)
    $f.Close(); $f.Dispose()
    return $r
}

function Attendi([double]$secondi) {
    $fine = (Get-Date).AddSeconds($secondi)
    while ((Get-Date) -lt $fine) {
        [System.Windows.Forms.Application]::DoEvents()
        Start-Sleep -Milliseconds 100
    }
}

# ---------------------------------------------------------------------
#  Logo e icone
# ---------------------------------------------------------------------
function Disegna-LogoT([int]$size) {
    $bmp = New-Object System.Drawing.Bitmap($size, $size)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = 'AntiAlias'
    $g.TextRenderingHint = 'AntiAlias'
    $g.Clear([System.Drawing.Color]::Transparent)
    $br = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        (New-Object System.Drawing.Point(0, 0)), (New-Object System.Drawing.Point($size, $size)),
        [System.Drawing.Color]::FromArgb(0, 215, 235), [System.Drawing.Color]::FromArgb(25, 85, 210))
    $g.FillEllipse($br, 1, 1, $size - 2, $size - 2)
    $font = New-Object System.Drawing.Font('Segoe UI', [float]($size * 0.30), [System.Drawing.FontStyle]::Bold, [System.Drawing.GraphicsUnit]::Pixel)
    $sf = New-Object System.Drawing.StringFormat
    $sf.Alignment = 'Center'; $sf.LineAlignment = 'Center'
    $g.DrawString('E.C.A.', $font, [System.Drawing.Brushes]::White, (New-Object System.Drawing.RectangleF(0, [float]($size * 0.03), $size, $size)), $sf)
    $g.Dispose()
    return $bmp
}

function Get-LogoImage {
    if ($script:LogoCache) { return $script:LogoCache }
    $b64 = ($LogoBase64 -replace '\s', '')
    if ($b64) {
        try {
            $bytes = [Convert]::FromBase64String($b64)
            $ms = New-Object System.IO.MemoryStream(, $bytes)
            $script:LogoCache = [System.Drawing.Image]::FromStream($ms)
            return $script:LogoCache
        } catch {}
    }
    $script:LogoCache = Disegna-LogoT 256
    return $script:LogoCache
}

function Get-LogoSviluppatore {
    if ($script:LogoDevCache) { return $script:LogoDevCache }
    $b64 = ($LogoSviluppatoreBase64 -replace '\s', '')
    if (-not $b64) { return $null }
    try {
        $ms = New-Object System.IO.MemoryStream(, [Convert]::FromBase64String($b64))
        $script:LogoDevCache = [System.Drawing.Image]::FromStream($ms)
    } catch { return $null }
    return $script:LogoDevCache
}

function Disegna-Adattata($g, $img, [float]$x, [float]$y, [float]$w, [float]$h) {
    $sc = [math]::Min($w / $img.Width, $h / $img.Height)
    $dw = [float]($img.Width * $sc); $dh = [float]($img.Height * $sc)
    $g.DrawImage($img, [float]($x + ($w - $dw) / 2), [float]($y + ($h - $dh) / 2), $dw, $dh)
}

# Icona per la barra: logo + pallino colorato (stato)
function Icona-Stato($punto) {
    $bmp = New-Object System.Drawing.Bitmap(32, 32)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = 'AntiAlias'
    $g.InterpolationMode = 'HighQualityBicubic'
    $g.Clear([System.Drawing.Color]::Transparent)
    Disegna-Adattata $g (Get-LogoImage) 0 0 32 32
    if ($punto) {
        $g.FillEllipse((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(18, 18, 22))), 17, 17, 15, 15)
        $g.FillEllipse((New-Object System.Drawing.SolidBrush($punto)), 19, 19, 11, 11)
    }
    $g.Dispose()
    return [System.Drawing.Icon]::FromHandle($bmp.GetHicon())
}

# Salva il logo come file .ico (per menu Start e App installate)
function Salva-Ico($percorso) {
    $bmp = New-Object System.Drawing.Bitmap(256, 256)
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = 'AntiAlias'
    $g.InterpolationMode = 'HighQualityBicubic'
    $g.Clear([System.Drawing.Color]::Transparent)
    Disegna-Adattata $g (Get-LogoImage) 0 0 256 256
    $g.Dispose()
    $ms = New-Object System.IO.MemoryStream
    $bmp.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png)
    $png = $ms.ToArray()
    $fs = [System.IO.File]::Create($percorso)
    $bw = New-Object System.IO.BinaryWriter($fs)
    $bw.Write([uint16]0); $bw.Write([uint16]1); $bw.Write([uint16]1)
    $bw.Write([byte]0); $bw.Write([byte]0); $bw.Write([byte]0); $bw.Write([byte]0)
    $bw.Write([uint16]1); $bw.Write([uint16]32)
    $bw.Write([uint32]$png.Length); $bw.Write([uint32]22)
    $bw.Write($png)
    $bw.Close()
}

# ---------------------------------------------------------------------
#  Ottimizzazioni di Windows (tutte reversibili)
# ---------------------------------------------------------------------
function Get-Tweaks {
    $dxP = 'HKCU:\Software\Microsoft\DirectX\UserGpuPreferences'
    $dxOld = Get-RegVal $dxP 'DirectXUserGlobalSettings'
    $dx = ''
    if ($dxOld) { $dx = [string]$dxOld }
    if ($dx -match 'SwapEffectUpgradeEnable=\d') {
        $dx = $dx -replace 'SwapEffectUpgradeEnable=\d', 'SwapEffectUpgradeEnable=1'
    } else {
        if ($dx -and -not $dx.EndsWith(';')) { $dx += ';' }
        $dx += 'SwapEffectUpgradeEnable=1;'
    }
    return @(
        # Modalita' Gioco di Windows
        @{ P = 'HKCU:\Software\Microsoft\GameBar'; N = 'AutoGameModeEnabled'; V = 1; T = 'DWord' },
        @{ P = 'HKCU:\Software\Microsoft\GameBar'; N = 'AllowAutoGameMode'; V = 1; T = 'DWord' },
        # Registrazione continua in sottofondo di Xbox (ruba FPS)
        @{ P = 'HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR'; N = 'HistoricalCaptureEnabled'; V = 0; T = 'DWord' },
        # Pianificazione GPU con accelerazione hardware
        @{ P = 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers'; N = 'HwSchMode'; V = 2; T = 'DWord' },
        # Ottimizzazioni per i giochi in finestra (Windows 11)
        @{ P = $dxP; N = 'DirectXUserGlobalSettings'; V = $dx; T = 'String' }
    )
}

# ---------------------------------------------------------------------
#  Piano energetico
# ---------------------------------------------------------------------
function Get-PianoAttivo {
    $o = (powercfg /getactivescheme) | Out-String
    if ($o -match $RegexGuid) { return $matches[0].ToLower() }
    return $null
}

function Get-NomePianoAttivo {
    $o = (powercfg /getactivescheme) | Out-String
    if ($o -match '\(([^)]+)\)') { return $matches[1] }
    return '?'
}

function Esiste-Piano($g) {
    if (-not $g) { return $false }
    $l = (powercfg /list) | Out-String
    return ($l -match [regex]::Escape($g))
}

function Prepara-PianoGioco {
    if (Esiste-Piano $GUID_ALTE) { return @{ Guid = $GUID_ALTE; Creato = $false } }
    foreach ($b in @($GUID_ALTE, $GUID_ULTIMATE)) {
        $o = (powercfg -duplicatescheme $b 2>&1) | Out-String
        if ($o -match $RegexGuid) {
            $g = $matches[0].ToLower()
            if (Esiste-Piano $g) { return @{ Guid = $g; Creato = $true } }
        }
    }
    return @{ Guid = $null; Creato = $false }
}

function Ripristina-PianoSalvato {
    if (Test-Path $FilePianoPrec) {
        try {
            $g = (Get-Content $FilePianoPrec -Raw).Trim()
            if (Esiste-Piano $g) { powercfg /setactive $g | Out-Null }
        } catch {}
        Remove-Item $FilePianoPrec -Force -ErrorAction SilentlyContinue
    }
}

# ---------------------------------------------------------------------
#  Analisi del PC -> rapporto di testo
# ---------------------------------------------------------------------
function Crea-Rapporto([string]$Percorso = $FileRapp) {
    $r = New-Object 'System.Collections.Generic.List[string]'
    $c = New-Object 'System.Collections.Generic.List[string]'

    $os = $null; $cpu = $null; $ram = @(); $gpus = @(); $cDisk = $null
    try { $os = Get-CimInstance Win32_OperatingSystem } catch {}
    try { $cpu = Get-CimInstance Win32_Processor | Select-Object -First 1 } catch {}
    try { $ram = @(Get-CimInstance Win32_PhysicalMemory) } catch {}
    try { $gpus = @(Get-CimInstance Win32_VideoController) } catch {}
    try { $cDisk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'" } catch {}

    # RAM
    $ramGB = 0; $vel = 0; $tipo = ''
    if ($ram.Count -gt 0) {
        $ramGB = [math]::Round((($ram | Measure-Object Capacity -Sum).Sum) / 1GB)
        $vel = [int]$ram[0].ConfiguredClockSpeed
        if (-not $vel) { $vel = [int]$ram[0].Speed }
        switch ([int]$ram[0].SMBIOSMemoryType) { 24 { $tipo = 'DDR3' } 26 { $tipo = 'DDR4' } 34 { $tipo = 'DDR5' } }
    }

    # Scheda video
    $gpu = $gpus | Where-Object { $_.Name -match 'NVIDIA|AMD|Radeon|Arc' } | Select-Object -First 1
    if (-not $gpu) { $gpu = $gpus | Select-Object -First 1 }
    $drvTxt = ''; $drvGiorni = -1; $hz = 0; $res = ''
    if ($gpu) {
        $drvTxt = [string]$gpu.DriverVersion
        if ($gpu.Name -match 'NVIDIA' -and [string]$gpu.DriverVersion -match '(\d+)\.(\d+)$') {
            $x = [string]$matches[1] + [string]$matches[2]
            if ($x.Length -ge 5) { $x = $x.Substring($x.Length - 5); $drvTxt = $x.Substring(0, 3) + '.' + $x.Substring(3) }
        }
        if ($gpu.DriverDate) {
            $dd = [datetime]$gpu.DriverDate
            $drvGiorni = [int]((Get-Date) - $dd).TotalDays
            $drvTxt += ' del ' + $dd.ToString('dd/MM/yyyy')
        }
        $hz = [int]$gpu.CurrentRefreshRate
        $res = '{0}x{1}' -f $gpu.CurrentHorizontalResolution, $gpu.CurrentVerticalResolution
    }

    # Dischi
    $dischi = @(); $hdd = $false
    try {
        foreach ($d in @(Get-PhysicalDisk)) {
            $dischi += ('{0} ({1}, {2} GB)' -f $d.FriendlyName, $d.MediaType, [math]::Round($d.Size / 1GB))
            if ([string]$d.MediaType -eq 'HDD') { $hdd = $true }
        }
    } catch {}

    # Cosa c'e' installato / aperto
    $haBedrock = $false; $haJava = $false
    try { if (Get-AppxPackage -Name 'Microsoft.MinecraftUWP' -ErrorAction Stop) { $haBedrock = $true } } catch {}
    if (Test-Path 'C:\XboxGames\Minecraft for Windows') { $haBedrock = $true }
    if ((Test-Path (Join-Path $env:APPDATA '.minecraft')) -or (Test-Path (Join-Path $env:USERPROFILE 'curseforge\minecraft'))) { $haJava = $true }
    $sfondoAnimato = [bool](Get-Process -Name 'Lively', 'wallpaper32', 'wallpaper64' -ErrorAction SilentlyContinue)

    # Stato delle ottimizzazioni
    $gm   = Get-RegVal 'HKCU:\Software\Microsoft\GameBar' 'AutoGameModeEnabled'
    $dvr  = Get-RegVal 'HKCU:\Software\Microsoft\Windows\CurrentVersion\GameDVR' 'HistoricalCaptureEnabled'
    $hags = Get-RegVal 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' 'HwSchMode'
    $dx   = [string](Get-RegVal 'HKCU:\Software\Microsoft\DirectX\UserGpuPreferences' 'DirectXUserGlobalSettings')
    $s1 = '[--]'; if ($gm -ne 0) { $s1 = '[OK]' }
    $s2 = '[--]'; if ($dvr -eq 0) { $s2 = '[OK]' }
    $s3 = '[--]'; if ($hags -eq 2) { $s3 = '[OK]' }
    $s4 = '[--]'; if ($dx -match 'SwapEffectUpgradeEnable=1') { $s4 = '[OK]' }

    # ---- Consigli personalizzati ----
    if ($ram.Count -eq 1) {
        $c.Add("Hai un solo banco di RAM, quindi lavora a 'canale singolo'. Aggiungerne un secondo IDENTICO (dual channel) di solito da' parecchi FPS in piu'.")
    }
    if ($ramGB -gt 0 -and $ramGB -lt 16) {
        $c.Add("Hai $ramGB GB di RAM: per molti giochi moderni (e per i modpack di Minecraft) arrivare a 16 GB aiuta tanto.")
    }
    if (($tipo -eq 'DDR4' -and $vel -gt 0 -and $vel -le 2666) -or ($tipo -eq 'DDR5' -and $vel -gt 0 -and $vel -le 4800)) {
        $c.Add("La RAM va a $vel MHz: potrebbe andare piu' veloce attivando il profilo XMP/EXPO nel BIOS. Fattelo fare da qualcuno pratico, e' una cosa da 1 minuto.")
    }
    if ($gpu -and $gpu.Name -match 'NVIDIA' -and $drvGiorni -gt 120) {
        $c.Add("Il driver della scheda video ha $drvGiorni giorni. Aggiornalo con la 'NVIDIA App' (si scarica da nvidia.com): i driver nuovi spesso danno FPS in piu'.")
    }
    if ($gpu -and $gpu.Name -match 'AMD|Radeon' -and $drvGiorni -gt 120) {
        $c.Add("Il driver della scheda video ha $drvGiorni giorni. Aggiornalo con 'AMD Software: Adrenalin' (da amd.com).")
    }
    if ($hz -gt 0 -and $hz -le 60) {
        $c.Add("Lo schermo e' impostato a $hz Hz. Se il tuo monitor supporta di piu' (75, 144...), attivalo: Impostazioni > Sistema > Schermo > Schermo avanzato > Frequenza di aggiornamento.")
    }
    if ($cDisk -and $cDisk.Size -gt 0 -and ($cDisk.FreeSpace / $cDisk.Size) -lt 0.15) {
        $c.Add("Il disco C: e' quasi pieno. Libera spazio (Impostazioni > Sistema > Archiviazione > Pulizia consigliata): un disco pieno rallenta tutto.")
    }
    if ($hdd) {
        $c.Add("Hai anche un disco meccanico (HDD): installa i giochi sull'SSD, caricano molto piu' in fretta e scattano meno.")
    }
    if ($gpu -and $gpu.Name -match 'NVIDIA') {
        $c.Add("Pannello di controllo NVIDIA (tasto destro sul desktop) > Gestisci impostazioni 3D > 'Modalita' di gestione dell'alimentazione' = 'Preferisci prestazioni massime'.")
        $c.Add("Per avere PIU' FPS e grafica quasi uguale: nello stesso menu attiva 'Ridimensionamento immagine' (NVIDIA Image Scaling). Il gioco viene calcolato un po' piu' piccolo e poi reso nitido.")
    }
    if ($gpu -and $gpu.Name -match 'AMD|Radeon') {
        $c.Add("Per avere PIU' FPS e grafica quasi uguale: in AMD Adrenalin attiva 'Radeon Super Resolution' o, nei giochi che lo hanno, 'FSR'.")
    }
    if ($gpu -and $gpu.Name -match '1650|1050|1060|970|960|RX 5[5-8]0') {
        $c.Add("La tua scheda video ha poca memoria video: nei giochi tieni le Texture su Medio/Alto, mai Ultra, cosi' eviti gli scatti.")
    }
    if ($sfondoAnimato) {
        $c.Add("Hai uno sfondo animato (Lively o Wallpaper Engine): nelle sue impostazioni scegli 'Metti in pausa' quando un gioco e' a schermo intero. Risparmi scheda video senza perdere lo sfondo.")
    }
    if ($haBedrock) {
        $c.Add("Minecraft Bedrock: l'impostazione che pesa di piu' e' la 'Distanza di rendering'. Per il PvP (es. Bedwars) bastano 8-12 chunk: molti piu' FPS e meno lag.")
    }
    if ($haJava) {
        $alloc = '4'
        if ($ramGB -ge 32) { $alloc = '8-10' } elseif ($ramGB -ge 16) { $alloc = '6-8' } elseif ($ramGB -ge 12) { $alloc = '5' } elseif ($ramGB -gt 0 -and $ramGB -lt 8) { $alloc = '3' }
        $c.Add("Minecraft Java / modpack: controlla che ci sia la mod Sodium (Fabric) o Embeddium (Forge/NeoForge), di solito alza tantissimo gli FPS. Nel launcher (o in CurseForge > Impostazioni > Minecraft) metti la RAM allocata a circa $alloc GB.")
    }
    if ($c.Count -eq 0) { $c.Add('Il tuo PC e'' gia'' messo bene: non ho trovato niente da sistemare!') }

    # ---- Scrittura del rapporto ----
    $r.Add('==============================================================')
    $r.Add('           TURBO GAMING ' + $Versione + ' - Rapporto del tuo PC')
    $r.Add('           ' + (Get-Date).ToString('dd/MM/yyyy HH:mm'))
    $r.Add('==============================================================')
    $r.Add('')
    $r.Add('IL TUO PC')
    if ($os)  { $r.Add('  Sistema:       ' + $os.Caption + ' (build ' + $os.BuildNumber + ')') }
    if ($cpu) { $r.Add('  Processore:    ' + ([string]$cpu.Name).Trim() + ' - ' + $cpu.NumberOfCores + ' core / ' + $cpu.NumberOfLogicalProcessors + ' thread') }
    $r.Add('  RAM:           ' + $ramGB + ' GB  (' + $ram.Count + ' banchi, ' + $tipo + ' ' + $vel + ' MHz)')
    if ($gpu) {
        $r.Add('  Scheda video:  ' + $gpu.Name + '  - driver ' + $drvTxt)
        $r.Add('  Schermo:       ' + $res + ' a ' + $hz + ' Hz')
    }
    if ($cDisk) { $r.Add('  Disco C:       ' + [math]::Round($cDisk.FreeSpace / 1GB) + ' GB liberi su ' + [math]::Round($cDisk.Size / 1GB) + ' GB') }
    foreach ($d in $dischi) { $r.Add('  Disco:         ' + $d) }
    $r.Add('  Piano energia: ' + (Get-NomePianoAttivo))
    $r.Add('')
    $r.Add('COSA FA TURBO GAMING DA SOLO')
    $r.Add("  $s1 Modalita' Gioco di Windows")
    $r.Add("  $s2 Registrazione Xbox in sottofondo spenta (ruba FPS)")
    $r.Add("  $s3 Pianificazione GPU hardware (attiva dopo un riavvio)")
    $r.Add("  $s4 Ottimizzazioni per i giochi in finestra")
    $r.Add("  [OK] Quando apri un gioco: piano 'Prestazioni elevate', priorita' alta")
    $r.Add("       al gioco, chiusura dei programmi inutili nascosti, pulizia RAM")
    $r.Add("       se sta finendo. Quando chiudi il gioco torna tutto normale.")
    $r.Add('')
    $r.Add('CONSIGLI PER TE (da fare una volta sola, a mano)')
    $i = 1
    foreach ($x in $c) { $r.Add('  ' + $i + '. ' + $x); $r.Add(''); $i++ }

    $avvio = @()
    try { $avvio = @(Get-CimInstance Win32_StartupCommand | ForEach-Object { $_.Caption } | Sort-Object -Unique) } catch {}
    $r.Add('PROGRAMMI CHE PARTONO DA SOLI ALL''ACCENSIONE (' + $avvio.Count + ')')
    foreach ($a in $avvio) { $r.Add('  - ' + $a) }
    $r.Add('  Quelli che non ti servono puoi spegnerli: tasto destro sulla barra')
    $r.Add('  in basso > Gestione attivita'' > App di avvio > Disabilita.')
    $r.Add('')
    $r.Add('COSA STA USANDO PIU'' RAM IN QUESTO MOMENTO')
    $top = Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 8
    foreach ($p in $top) {
        $riga = '  - {0,-30} {1,6} MB' -f $p.ProcessName, [math]::Round($p.WorkingSet64 / 1MB)
        $r.Add($riga)
    }
    $r.Add('')
    $r.Add('--------------------------------------------------------------')
    $r.Add('Per riaprire questo rapporto: clicca il logo di Turbo Gaming vicino')
    $r.Add('all''orologio (se non lo vedi, clicca la freccetta ^) oppure cerca')
    $r.Add('"Turbo Gaming" nel menu Start.')
    $r.Add('')
    $r.Add('Turbo Gaming ' + $Versione + ' - sviluppato da ' + $Sviluppatore)
    if ($SitoWeb) { $r.Add($SitoWeb) }

    $r | Out-File -FilePath $Percorso -Encoding UTF8
}

# ---------------------------------------------------------------------
#  Gestione istanze / installazione / disinstallazione
# ---------------------------------------------------------------------
function Get-IstanzeTray {
    return @(Get-CimInstance Win32_Process -Filter "Name='powershell.exe'" -ErrorAction SilentlyContinue |
        Where-Object {
            $_.ProcessId -ne $PID -and $_.CommandLine -like '*-File*TurboGaming.ps1*' -and
            $_.CommandLine -notlike '*-Installa*' -and $_.CommandLine -notlike '*-Disinstalla*' -and $_.CommandLine -notlike '*-Apri*'
        })
}

function Ferma-Istanze {
    try { Stop-ScheduledTask -TaskName $NomeTask -ErrorAction SilentlyContinue } catch {}
    foreach ($p in (Get-IstanzeTray)) { try { Stop-Process -Id $p.ProcessId -Force -ErrorAction Stop } catch {} }
    Start-Sleep -Milliseconds 800
}

# Solo amministratori e sistema possono modificare la cartella del programma
function Proteggi-Cartella {
    try {
        & icacls.exe $Base /inheritance:r /grant:r '*S-1-5-18:(OI)(CI)F' '*S-1-5-32-544:(OI)(CI)F' '*S-1-5-32-545:(OI)(CI)RX' 2>&1 | Out-Null
        & icacls.exe (Join-Path $Base '*') /reset /T /C 2>&1 | Out-Null
    } catch {}
}

function Registra-Task([string]$Modo = 'headless') {
    $utente = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name
    $arg = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$Script`""
    # --headless = nessuna finestra nera all'avvio
    if ($Modo -eq 'headless') { $arg = '--headless ' + $arg }
    $azione = New-ScheduledTaskAction -Execute $Conhost -Argument $arg
    $avvio = New-ScheduledTaskTrigger -AtLogOn -User $utente
    $avvio.Delay = 'PT20S'
    $chi = New-ScheduledTaskPrincipal -UserId $utente -LogonType Interactive -RunLevel Highest
    $imp = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries `
        -ExecutionTimeLimit ([TimeSpan]::Zero) -MultipleInstances IgnoreNew -StartWhenAvailable
    Register-ScheduledTask -TaskName $NomeTask -Action $azione -Trigger $avvio -Principal $chi -Settings $imp `
        -Description "Turbo Gaming $Versione di $Sviluppatore`: ottimizza il PC quando giochi" -Force | Out-Null
}

function Attendi-Tray([int]$secondi) {
    for ($i = 0; $i -lt $secondi; $i++) {
        Attendi 1
        if ((Get-IstanzeTray).Count -gt 0) { return $true }
    }
    return $false
}

function Crea-Collegamento {
    try {
        $ws = New-Object -ComObject WScript.Shell
        $lnk = $ws.CreateShortcut($Collegamento)
        $lnk.TargetPath = $Conhost
        $lnk.Arguments = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$Script`" -Apri"
        $lnk.IconLocation = $FileIco
        $lnk.Description = 'Turbo Gaming - analisi del PC e ottimizzazione per i giochi'
        $lnk.WorkingDirectory = $Base
        $lnk.Save()
    } catch { Log "Collegamento non creato: $_" }
}

function Registra-Disinstallazione {
    try {
        $cmd = "`"$Conhost`" powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File `"$Script`" -Disinstalla"
        Set-RegVal $ChiaveUninst 'DisplayName' 'Turbo Gaming' 'String'
        Set-RegVal $ChiaveUninst 'DisplayVersion' $Versione 'String'
        Set-RegVal $ChiaveUninst 'Publisher' $Sviluppatore 'String'
        Set-RegVal $ChiaveUninst 'DisplayIcon' $FileIco 'String'
        Set-RegVal $ChiaveUninst 'InstallLocation' $Base 'String'
        Set-RegVal $ChiaveUninst 'UninstallString' $cmd 'String'
        Set-RegVal $ChiaveUninst 'InstallDate' ((Get-Date).ToString('yyyyMMdd')) 'String'
        Set-RegVal $ChiaveUninst 'NoModify' 1 'DWord'
        Set-RegVal $ChiaveUninst 'NoRepair' 1 'DWord'
        Set-RegVal $ChiaveUninst 'EstimatedSize' 300 'DWord'
        if ($SitoWeb) { Set-RegVal $ChiaveUninst 'URLInfoAbout' $SitoWeb 'String' }
    } catch { Log "Voce App installate non creata: $_" }
}

function Disinstalla-Tutto {
    Ripristina-PianoSalvato
    $st = Leggi-Stato
    if ($st -and $st.Backup) {
        foreach ($b in @($st.Backup)) { Ripristina-RegVal $b.P $b.N $b.Old $b.T }
    }
    if ($st -and $st.PianoCreato -and $st.PianoGioco) {
        if ((Get-PianoAttivo) -eq $st.PianoGioco) { powercfg /setactive $GUID_BILANCIATO | Out-Null }
        powercfg /delete $st.PianoGioco 2>&1 | Out-Null
    }
    Unregister-ScheduledTask -TaskName $NomeTask -Confirm:$false -ErrorAction SilentlyContinue
    Remove-Item $Collegamento -Force -ErrorAction SilentlyContinue
    Remove-Item $ChiaveUninst -Recurse -Force -ErrorAction SilentlyContinue
    Start-Process cmd.exe -ArgumentList "/c timeout /t 3 /nobreak >nul & rmdir /s /q `"$Base`"" -WindowStyle Hidden
}

function Esegui-Installazione($avanza) {
    $esito = @{ Riavvio = $false; AvvioOk = $true }

    & $avanza 8 'Fermo le versioni precedenti...'
    Ferma-Istanze
    Ripristina-PianoSalvato

    & $avanza 18 'Copio i file...'
    New-Item -ItemType Directory -Force -Path $Base | Out-Null
    $origine = $QuestoScript
    if ($origine -and ((Resolve-Path -LiteralPath $origine).Path -ne $Script)) {
        Copy-Item -LiteralPath $origine -Destination $Script -Force
    }
    if (-not (Test-Path $FileGiochi)) { $GiochiPredefiniti | Set-Content -Path $FileGiochi -Encoding UTF8 }
    if (-not (Test-Path $FileChiudi)) { $ChiudiPredefiniti | Set-Content -Path $FileChiudi -Encoding UTF8 }
    try { Salva-Ico $FileIco } catch { Log "Icona non creata: $_" }
    Proteggi-Cartella

    & $avanza 35 'Ottimizzo Windows per i giochi...'
    $st = Leggi-Stato
    $tweaks = Get-Tweaks
    if ($st -and $st.Backup) {
        $backup = @($st.Backup)
    } else {
        $backup = @(foreach ($t in $tweaks) { [pscustomobject]@{ P = $t.P; N = $t.N; T = $t.T; Old = (Get-RegVal $t.P $t.N) } })
    }
    $hagsPrima = Get-RegVal 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers' 'HwSchMode'
    foreach ($t in $tweaks) { try { Set-RegVal $t.P $t.N $t.V $t.T } catch { Log "Ottimizzazione non riuscita: $($t.N)" } }
    if ($hagsPrima -ne 2) { $esito.Riavvio = $true }
    if ($st -and $st.PianoGioco -and (Esiste-Piano $st.PianoGioco)) {
        $piano = @{ Guid = [string]$st.PianoGioco; Creato = [bool]$st.PianoCreato }
    } else {
        $piano = Prepara-PianoGioco
    }
    Salva-Stato ([ordered]@{ Versione = $Versione; Backup = $backup; PianoGioco = $piano.Guid; PianoCreato = $piano.Creato })

    & $avanza 55 'Analizzo il tuo PC (qualche secondo)...'
    try { Crea-Rapporto $FileRapp } catch { Log "Rapporto non completo: $_" }

    & $avanza 72 "Imposto l'avvio automatico..."
    Registra-Task 'headless'
    Start-ScheduledTask -TaskName $NomeTask
    if (-not (Attendi-Tray 8)) {
        Registra-Task 'normale'
        Start-ScheduledTask -TaskName $NomeTask
        if (-not (Attendi-Tray 8)) { $esito.AvvioOk = $false }
    }

    & $avanza 90 'Aggiungo Turbo Gaming al menu Start...'
    Crea-Collegamento
    Registra-Disinstallazione
    Remove-Item (Join-Path $env:TEMP 'TurboGaming_Setup.bat') -Force -ErrorAction SilentlyContinue

    & $avanza 100 'Fatto!'
    Log "Installazione $Versione completata"
    return $esito
}

# ---------------------------------------------------------------------
#  FINESTRA DI INSTALLAZIONE
# ---------------------------------------------------------------------
function Nuova-Label($testo, $x, $y, $w, $h, $dim, $stile, $colore) {
    $l = New-Object System.Windows.Forms.Label
    $l.Text = $testo
    $l.Location = New-Object System.Drawing.Point($x, $y)
    $l.Size = New-Object System.Drawing.Size($w, $h)
    $l.Font = New-Object System.Drawing.Font('Segoe UI', [float]$dim, [System.Drawing.FontStyle]$stile)
    $l.ForeColor = $colore
    $l.BackColor = [System.Drawing.Color]::Transparent
    return $l
}

function Nuovo-Bottone($testo, $x, [bool]$primario) {
    $b = New-Object System.Windows.Forms.Button
    $b.Text = $testo
    $b.Location = New-Object System.Drawing.Point($x, 412)
    $b.Size = New-Object System.Drawing.Size(130, 40)
    $b.FlatStyle = 'Flat'
    $b.Font = New-Object System.Drawing.Font('Segoe UI', [float]10, [System.Drawing.FontStyle]::Bold)
    $b.Cursor = [System.Windows.Forms.Cursors]::Hand
    if ($primario) {
        $b.BackColor = $ColAccento; $b.ForeColor = [System.Drawing.Color]::White
        $b.FlatAppearance.BorderSize = 0
    } else {
        $b.BackColor = $ColPannello; $b.ForeColor = $ColTesto
        $b.FlatAppearance.BorderSize = 1
        $b.FlatAppearance.BorderColor = [System.Drawing.Color]::FromArgb(50, 70, 115)
    }
    return $b
}

function Mostra-Fase([string]$fase) {
    $UI.Fase = $fase
    foreach ($k in @('Elenco', 'Nota')) { $UI[$k].Visible = ($fase -eq 'benvenuto') }
    foreach ($k in @('Stato', 'Barra')) { $UI[$k].Visible = ($fase -eq 'lavoro') }
    foreach ($k in @('FineTitolo', 'FineTesto', 'Grazie')) { $UI[$k].Visible = ($fase -eq 'fine') }
    $UI.Check.Visible = ($fase -eq 'fine' -and $UI.MostraCheck)
    $UI.BtnPrincipale.Visible = ($fase -ne 'lavoro')
    $UI.BtnSecondario.Visible = ($fase -eq 'benvenuto' -and $UI.GiaInstallato)
    $UI.BtnAnnulla.Visible = ($fase -eq 'benvenuto' -and -not $UI.GiaInstallato)
    if ($fase -eq 'fine') { $UI.BtnPrincipale.Text = 'Fine' }
    [System.Windows.Forms.Application]::DoEvents()
}

function Mostra-Installer {
    $script:UI = @{ Fase = 'benvenuto'; MostraCheck = $true }
    $UI.GiaInstallato = [bool](Get-ScheduledTask -TaskName $NomeTask -ErrorAction SilentlyContinue)

    $f = New-Object System.Windows.Forms.Form
    $UI.Form = $f
    $f.Text = 'Installazione di Turbo Gaming'
    $f.ClientSize = New-Object System.Drawing.Size(620, 470)
    $f.StartPosition = 'CenterScreen'
    $f.FormBorderStyle = 'FixedSingle'
    $f.MaximizeBox = $false
    $f.BackColor = $ColSfondo
    $f.ForeColor = $ColTesto
    try { $f.Icon = Icona-Stato $null } catch {}

    # Intestazione: logo + nome
    $pic = New-Object System.Windows.Forms.PictureBox
    $pic.Location = New-Object System.Drawing.Point(34, 30)
    $pic.Size = New-Object System.Drawing.Size(92, 92)
    $pic.SizeMode = 'Zoom'
    $pic.BackColor = [System.Drawing.Color]::Transparent
    $pic.Image = Get-LogoImage
    $f.Controls.Add($pic)
    $f.Controls.Add((Nuova-Label 'Turbo Gaming' 140 34 440 46 24 'Bold' $ColTesto))
    $f.Controls.Add((Nuova-Label 'Più FPS quando giochi. Zero pensieri.' 143 80 440 24 11 'Regular' $ColAccentoTesto))
    $f.Controls.Add((Nuova-Label "Versione $Versione  ·  di $Sviluppatore" 143 104 440 20 9 'Regular' $ColGrigio))

    $linea = New-Object System.Windows.Forms.Panel
    $linea.Location = New-Object System.Drawing.Point(34, 140)
    $linea.Size = New-Object System.Drawing.Size(552, 1)
    $linea.BackColor = [System.Drawing.Color]::FromArgb(35, 52, 90)
    $f.Controls.Add($linea)

    # --- Fase benvenuto ---
    $elenco = "✓   Riconosce da solo quando apri un gioco`n" +
              "✓   Dà la massima potenza al gioco e chiude i programmi inutili nascosti`n" +
              "✓   Libera la RAM quando sta per finire`n" +
              "✓   Analizza il tuo PC e ti dà consigli su misura`n" +
              "✓   Quando chiudi il gioco rimette tutto com'era`n" +
              "✓   Si disinstalla in un click, senza lasciare tracce"
    $UI.Elenco = Nuova-Label $elenco 38 160 550 170 10.5 'Regular' $ColTesto
    $nota = 'Parte da solo ogni volta che accendi il PC. Tu non devi fare niente.'
    if ($UI.GiaInstallato) { $nota = 'Turbo Gaming è già installato su questo PC: puoi aggiornarlo o disinstallarlo.' }
    $UI.Nota = Nuova-Label $nota 38 340 550 44 9.5 'Italic' $ColGrigio

    # --- Fase lavoro ---
    $UI.Stato = Nuova-Label 'Preparazione...' 38 220 550 30 11 'Regular' $ColTesto
    $UI.Barra = New-Object System.Windows.Forms.ProgressBar
    $UI.Barra.Location = New-Object System.Drawing.Point(38, 260)
    $UI.Barra.Size = New-Object System.Drawing.Size(546, 16)
    $UI.Barra.Style = 'Continuous'

    # --- Fase fine ---
    $UI.FineTitolo = Nuova-Label 'Installazione completata!' 38 158 550 40 17 'Bold' $ColVerde
    $UI.FineTesto  = Nuova-Label '' 38 202 550 120 10.5 'Regular' $ColTesto
    $UI.Grazie     = Nuova-Label '' 38 324 550 44 11 'Italic' $ColAccentoTesto
    $UI.Check = New-Object System.Windows.Forms.CheckBox
    $UI.Check.Text = "Mostrami l'analisi del mio PC"
    $UI.Check.Checked = $true
    $UI.Check.Location = New-Object System.Drawing.Point(40, 374)
    $UI.Check.Size = New-Object System.Drawing.Size(400, 26)
    $UI.Check.Font = New-Object System.Drawing.Font('Segoe UI', [float]10)
    $UI.Check.ForeColor = $ColTesto

    foreach ($k in @('Elenco', 'Nota', 'Stato', 'Barra', 'FineTitolo', 'FineTesto', 'Grazie', 'Check')) { $f.Controls.Add($UI[$k]) }

    # Firma in basso
    $logoDev = Get-LogoSviluppatore
    if ($logoDev) {
        $f.Controls.Add((Nuova-Label 'sviluppato da' 34 406 200 18 8 'Regular' $ColGrigio))
        $picDev = New-Object System.Windows.Forms.PictureBox
        $picDev.Location = New-Object System.Drawing.Point(34, 424)
        $picDev.Size = New-Object System.Drawing.Size(96, 36)
        $picDev.SizeMode = 'Zoom'
        $picDev.BackColor = [System.Drawing.Color]::Transparent
        $picDev.Image = $logoDev
        $f.Controls.Add($picDev)
    } else {
        $f.Controls.Add((Nuova-Label "© $((Get-Date).Year) $Sviluppatore" 34 424 260 22 9 'Regular' $ColGrigio))
    }
    if ($SitoWeb) {
        $link = New-Object System.Windows.Forms.LinkLabel
        $link.Text = 'Sito / aggiornamenti'
        $link.Location = New-Object System.Drawing.Point(140, 436)
        $link.Size = New-Object System.Drawing.Size(160, 20)
        $link.LinkColor = $ColAccentoTesto; $link.ActiveLinkColor = $ColTesto
        $link.Font = New-Object System.Drawing.Font('Segoe UI', [float]8.5)
        $link.Add_LinkClicked({ try { Start-Process $SitoWeb } catch {} })
        $f.Controls.Add($link)
    }

    # Bottoni
    $testoPrincipale = 'Installa'
    if ($UI.GiaInstallato) { $testoPrincipale = 'Aggiorna' }
    $UI.BtnPrincipale = Nuovo-Bottone $testoPrincipale 456 $true
    $UI.BtnSecondario = Nuovo-Bottone 'Disinstalla' 316 $false
    $UI.BtnAnnulla    = Nuovo-Bottone 'Annulla' 316 $false
    $f.Controls.Add($UI.BtnPrincipale); $f.Controls.Add($UI.BtnSecondario); $f.Controls.Add($UI.BtnAnnulla)
    $f.AcceptButton = $UI.BtnPrincipale

    $UI.BtnAnnulla.Add_Click({ $UI.Form.Close() })

    $UI.BtnPrincipale.Add_Click({
        if ($UI.Fase -eq 'fine') {
            if ($UI.MostraCheck -and $UI.Check.Checked -and (Test-Path $FileRapp)) {
                Start-Process notepad.exe -ArgumentList "`"$FileRapp`""
            }
            $UI.Form.Close()
            return
        }
        if ($UI.Fase -ne 'benvenuto') { return }
        Mostra-Fase 'lavoro'
        try {
            $esito = Esegui-Installazione {
                param($pct, $testo)
                $UI.Barra.Value = [int]$pct
                $UI.Stato.Text = $testo
                [System.Windows.Forms.Application]::DoEvents()
            }
            $t = "Da ora Turbo Gaming parte da solo ogni volta che accendi il PC.`n`n" +
                 "Trovi il suo logo vicino all'orologio (se non lo vedi clicca la freccetta ^). " +
                 "Quando giochi compare un pallino verde: vuol dire che il PC sta andando al massimo."
            if ($esito.Riavvio) { $t += "`n`nRiavvia il PC una volta, così si attiva anche la pianificazione GPU." }
            if (-not $esito.AvvioOk) { $t += "`n`nNota: non è partito subito, partirà da solo al prossimo riavvio." }
            $UI.FineTesto.Text = $t
            $UI.Grazie.Text = "Grazie per aver scelto Turbo Gaming!   —  $Sviluppatore"
        } catch {
            $UI.FineTitolo.Text = 'Qualcosa è andato storto'
            $UI.FineTitolo.ForeColor = $ColArancio
            $UI.FineTesto.Text = "L'installazione non è stata completata.`n`nErrore: $_"
            $UI.MostraCheck = $false
        }
        Mostra-Fase 'fine'
    })

    $UI.BtnSecondario.Add_Click({
        $r = Msg "Vuoi disinstallare Turbo Gaming e rimettere tutte le impostazioni come prima?" 'YesNo' 'Question'
        if ([string]$r -ne 'Yes') { return }
        Mostra-Fase 'lavoro'
        $UI.Stato.Text = 'Disinstallo e rimetto tutto come prima...'
        $UI.Barra.Value = 40
        [System.Windows.Forms.Application]::DoEvents()
        Ferma-Istanze
        Disinstalla-Tutto
        $UI.Barra.Value = 100
        $UI.MostraCheck = $false
        $UI.FineTitolo.Text = 'Turbo Gaming è stato disinstallato'
        $UI.FineTesto.Text = "Tutte le impostazioni sono tornate come prima e non è rimasto niente sul PC.`n`nRiavvia il PC quando vuoi per completare."
        $UI.Grazie.Text = "Grazie per averlo provato!   —  $Sviluppatore"
        Mostra-Fase 'fine'
    })

    $f.Add_FormClosing({ if ($UI.Fase -eq 'lavoro') { $_.Cancel = $true } })
    $f.Add_Shown({ $UI.Form.TopMost = $true; $UI.Form.Activate(); $UI.Form.TopMost = $false })

    Mostra-Fase 'benvenuto'
    [void]$f.ShowDialog()
}

function Disinstalla-Guidata {
    $r = Msg "Vuoi disinstallare Turbo Gaming e rimettere tutte le impostazioni come prima?" 'YesNo' 'Question'
    if ([string]$r -ne 'Yes') { return }
    Ferma-Istanze
    Disinstalla-Tutto
    [void](Msg "Turbo Gaming è stato disinstallato e le impostazioni sono tornate come prima.`n`nGrazie per averlo provato!`n—  $Sviluppatore")
}

# Dal menu Start: avvia Turbo Gaming se è spento e mostra l'analisi del PC
function Apri-Pannello {
    if ((Get-IstanzeTray).Count -eq 0) { try { Start-ScheduledTask -TaskName $NomeTask -ErrorAction Stop } catch {} }
    $p = Join-Path $env:TEMP 'TurboGaming_Rapporto.txt'
    try { Crea-Rapporto $p } catch {}
    if (Test-Path $p) { Start-Process notepad.exe -ArgumentList "`"$p`"" }
}

# ---------------------------------------------------------------------
#  MODALITA' IN SOTTOFONDO (logo vicino all'orologio)
# ---------------------------------------------------------------------
$S = @{
    InGioco = $false; Pausa = $false; Assente = 0; Tick = 0
    Percorsi = @{}; Chiusi = @(); Liberati = 0; PidGioco = 0; NomeGioco = ''
    PianoGioco = $null; PianoPrecedente = $null; OneDrivePath = $null; MemOK = $false
    Giochi = @(); DaChiudere = @(); TempoGiochi = $null; TempoChiudi = $null; Notifiche = $true
}

function Taglia([string]$t) {
    if ($t.Length -gt 63) { return $t.Substring(0, 63) }
    return $t
}

function Avviso($titolo, $testo) {
    if (-not $S.Notifiche) { return }
    try { $S.Icona.ShowBalloonTip(4000, $titolo, $testo, [System.Windows.Forms.ToolTipIcon]::Info) } catch {}
}

function Aggiorna-Liste {
    $t1 = [datetime]::MinValue; $t2 = [datetime]::MinValue
    if (Test-Path $FileGiochi) { $t1 = (Get-Item $FileGiochi).LastWriteTime }
    if (Test-Path $FileChiudi) { $t2 = (Get-Item $FileChiudi).LastWriteTime }
    if ($t1 -ne $S.TempoGiochi -or $t2 -ne $S.TempoChiudi) {
        $S.Giochi = Leggi-Lista $FileGiochi
        $S.DaChiudere = Leggi-Lista $FileChiudi
        $S.TempoGiochi = $t1; $S.TempoChiudi = $t2
    }
}

function Trova-Gioco($procs) {
    foreach ($p in $procs) { if ($S.Giochi -contains $p.ProcessName) { return $p } }
    foreach ($p in $procs) {
        if ($p.ProcessName -match $RegexEscludi) { continue }
        $path = $S.Percorsi[$p.Id]          # percorso in memoria = controllo leggero
        if ($null -eq $path) {
            $path = ''
            try { $path = [string]$p.Path } catch {}
            $S.Percorsi[$p.Id] = $path
        }
        if (-not $path -or $path -notmatch $RegexPercorsiGiochi) { continue }
        if ($p.MainWindowHandle -eq [IntPtr]::Zero) { continue }   # un gioco ha sempre una finestra
        return $p
    }
    return $null
}

function Imposta-Priorita($p) {
    try {
        if ($p.PriorityClass -ne [System.Diagnostics.ProcessPriorityClass]::High) {
            $p.PriorityClass = [System.Diagnostics.ProcessPriorityClass]::High
        }
    } catch {}
}

function Chiudi-Sottofondo($procs, $gioco) {
    $liberati = 0
    $gruppi = $procs | Where-Object { $_.Id -ne $gioco.Id -and ($S.DaChiudere -contains $_.ProcessName) } | Group-Object ProcessName
    foreach ($gr in $gruppi) {
        # se il programma ha una finestra aperta NON lo tocco
        $conFinestra = @($gr.Group | Where-Object { $_.MainWindowHandle -ne [IntPtr]::Zero })
        if ($conFinestra.Count -gt 0) { continue }
        $liberati += [double](($gr.Group | Measure-Object WorkingSet64 -Sum).Sum)
        if ($gr.Name -eq 'OneDrive') { try { $S.OneDrivePath = [string]$gr.Group[0].Path } catch {} }
        foreach ($p in $gr.Group) { try { $p.Kill() } catch {} }
        if ($S.Chiusi -notcontains $gr.Name) { $S.Chiusi += $gr.Name }
        Log "Chiuso in sottofondo: $($gr.Name)"
    }
    return $liberati
}

function Svuota-RAM {
    if (-not $S.MemOK) { return }
    try {
        $m = Get-CimInstance Win32_PerfRawData_PerfOS_Memory -ErrorAction Stop
        $libera = [double]$m.FreeAndZeroPageListBytes
        $standby = [double]$m.StandbyCacheNormalPriorityBytes + [double]$m.StandbyCacheReserveBytes + [double]$m.StandbyCacheCoreBytes
        if ($libera -lt 1GB -and $standby -gt 1GB) {
            $esito = [TurboGamingMem]::SvuotaStandby()
            Log ('Pulizia RAM: libera era {0} MB, in attesa {1} MB, esito {2}' -f [math]::Round($libera / 1MB), [math]::Round($standby / 1MB), $esito)
        }
    } catch { Log "Errore pulizia RAM: $_" }
}

function Avvia-Gioco($g, $procs) {
    $S.InGioco = $true; $S.Assente = 0
    $S.PidGioco = $g.Id; $S.NomeGioco = $g.ProcessName
    $S.Chiusi = @(); $S.Liberati = 0; $S.Inizio = Get-Date

    $S.PianoPrecedente = Get-PianoAttivo
    if ($S.PianoGioco -and $S.PianoPrecedente -and $S.PianoPrecedente -ne $S.PianoGioco) {
        Set-Content -Path $FilePianoPrec -Value $S.PianoPrecedente
        powercfg /setactive $S.PianoGioco | Out-Null
    }
    Imposta-Priorita $g
    $S.Liberati += Chiudi-Sottofondo $procs $g

    $S.Icona.Icon = $S.IconaGioco
    $S.Icona.Text = Taglia "Turbo Gaming - ATTIVO su $($S.NomeGioco)"
    $S.VoceStato.Text = "ATTIVO su: $($S.NomeGioco)"
    $mb = [math]::Round($S.Liberati / 1MB)
    Avviso 'Turbo attivo!' "Massima potenza per $($S.NomeGioco). Programmi nascosti chiusi: $(@($S.Chiusi).Count) ($mb MB liberati)."
    Log "Gioco avviato: $($S.NomeGioco) (chiusi: $($S.Chiusi -join ', '))"
}

function Ferma-Gioco {
    $S.InGioco = $false
    if ($S.PianoPrecedente -and $S.PianoPrecedente -ne $S.PianoGioco -and (Esiste-Piano $S.PianoPrecedente)) {
        powercfg /setactive $S.PianoPrecedente | Out-Null
    }
    Remove-Item $FilePianoPrec -Force -ErrorAction SilentlyContinue
    if ($S.Chiusi -contains 'OneDrive' -and $S.OneDrivePath -and (Test-Path $S.OneDrivePath)) {
        # riapro OneDrive come utente normale
        try { Start-Process explorer.exe -ArgumentList "`"$($S.OneDrivePath)`"" } catch {}
    }
    $min = 0
    if ($S.Inizio) { $min = [math]::Round(((Get-Date) - $S.Inizio).TotalMinutes) }
    $S.Icona.Icon = $S.IconaNormale
    $S.Icona.Text = 'Turbo Gaming - in attesa di un gioco'
    $S.VoceStato.Text = 'In attesa di un gioco...'
    Avviso 'Partita finita' "PC tornato in modalità normale. Hai giocato $min minuti."
    Log "Gioco chiuso: $($S.NomeGioco) dopo $min minuti"
}

function Controlla {
    $S.Tick++
    if ($S.Tick % 5 -eq 1) { Aggiorna-Liste }
    if ($S.Pausa) { return }
    if ($S.Percorsi.Count -gt 400) { $S.Percorsi = @{} }
    $procs = @(Get-Process)
    $g = Trova-Gioco $procs
    if ($g) {
        $S.Assente = 0
        if (-not $S.InGioco) {
            Avvia-Gioco $g $procs
        } else {
            if ($g.Id -ne $S.PidGioco) { $S.PidGioco = $g.Id; Imposta-Priorita $g }
            if ($S.Tick % 15 -eq 0) {
                # ogni minuto circa: ricontrollo tutto
                Imposta-Priorita $g
                $S.Liberati += Chiudi-Sottofondo $procs $g
                Svuota-RAM
            }
        }
    } elseif ($S.InGioco) {
        $S.Assente++
        if ($S.Assente -ge 3) { Ferma-Gioco }
    }
}

function Avvia-Tray {
    $creato = $false
    $script:Mutex = New-Object System.Threading.Mutex($true, 'Global\TurboGaming_Istanza', [ref]$creato)
    if (-not $creato) { return }
    Log "Avvio in sottofondo (versione $Versione)"
    [System.Windows.Forms.Application]::EnableVisualStyles()

    Ripristina-PianoSalvato   # se il PC si era spento durante un gioco
    try { Add-Type -TypeDefinition $CodiceMem -ErrorAction Stop; $S.MemOK = $true } catch { Log "Pulizia RAM non disponibile: $_" }
    $S.Notifiche = -not (Test-Path $FileNoNotifiche)

    $st = Leggi-Stato
    if ($st -and $st.PianoGioco -and (Esiste-Piano ([string]$st.PianoGioco))) {
        $S.PianoGioco = [string]$st.PianoGioco
    } else {
        $p = Prepara-PianoGioco
        $S.PianoGioco = $p.Guid
        $bk = $null; if ($st) { $bk = $st.Backup }
        Salva-Stato ([ordered]@{ Versione = $Versione; Backup = $bk; PianoGioco = $p.Guid; PianoCreato = $p.Creato })
    }
    Aggiorna-Liste

    $S.IconaNormale = Icona-Stato $null
    $S.IconaGioco   = Icona-Stato $ColVerde
    $S.IconaPausa   = Icona-Stato $ColArancio

    $S.Icona = New-Object System.Windows.Forms.NotifyIcon
    $S.Icona.Icon = $S.IconaNormale
    $S.Icona.Text = 'Turbo Gaming - in attesa di un gioco'

    $menu = New-Object System.Windows.Forms.ContextMenuStrip
    $S.VoceStato = $menu.Items.Add('In attesa di un gioco...')
    $S.VoceStato.Enabled = $false
    [void]$menu.Items.Add((New-Object System.Windows.Forms.ToolStripSeparator))

    $vRapp = $menu.Items.Add('Apri il rapporto del PC')
    $vRapp.Add_Click({
        try { Crea-Rapporto $FileRapp } catch {}
        Start-Process notepad.exe -ArgumentList "`"$FileRapp`""
    })

    $S.VocePausa = $menu.Items.Add('Metti in pausa')
    $S.VocePausa.Add_Click({
        if ($S.Pausa) {
            $S.Pausa = $false
            $S.VocePausa.Text = 'Metti in pausa'
            $S.VoceStato.Text = 'In attesa di un gioco...'
            $S.Icona.Icon = $S.IconaNormale
            $S.Icona.Text = 'Turbo Gaming - in attesa di un gioco'
        } else {
            if ($S.InGioco) { Ferma-Gioco }
            $S.Pausa = $true
            $S.VocePausa.Text = 'Riattiva'
            $S.VoceStato.Text = 'IN PAUSA'
            $S.Icona.Icon = $S.IconaPausa
            $S.Icona.Text = 'Turbo Gaming - in pausa'
        }
    })

    $vNotif = New-Object System.Windows.Forms.ToolStripMenuItem('Mostra notifiche')
    $vNotif.Checked = $S.Notifiche
    $vNotif.CheckOnClick = $true
    $vNotif.Add_Click({
        $S.Notifiche = $this.Checked
        if ($S.Notifiche) { Remove-Item $FileNoNotifiche -Force -ErrorAction SilentlyContinue }
        else { Set-Content -Path $FileNoNotifiche -Value 'off' }
    })
    [void]$menu.Items.Add($vNotif)

    $vAvanz = New-Object System.Windows.Forms.ToolStripMenuItem('Impostazioni avanzate')
    $v1 = $vAvanz.DropDownItems.Add('Modifica la lista dei giochi')
    $v1.Add_Click({ Start-Process notepad.exe -ArgumentList "`"$FileGiochi`"" })
    $v2 = $vAvanz.DropDownItems.Add('Modifica i programmi da chiudere')
    $v2.Add_Click({ Start-Process notepad.exe -ArgumentList "`"$FileChiudi`"" })
    $v3 = $vAvanz.DropDownItems.Add('Apri il registro attività')
    $v3.Add_Click({ if (Test-Path $FileLog) { Start-Process notepad.exe -ArgumentList "`"$FileLog`"" } })
    [void]$menu.Items.Add($vAvanz)

    $vInfo = $menu.Items.Add('Informazioni')
    $vInfo.Add_Click({
        $t = "Turbo Gaming $Versione`n`nSviluppato da $Sviluppatore"
        if ($SitoWeb) { $t += "`n$SitoWeb" }
        $t += "`n`nGrazie per usarlo!"
        [void](Msg $t)
    })

    [void]$menu.Items.Add((New-Object System.Windows.Forms.ToolStripSeparator))

    $vDis = $menu.Items.Add('Disinstalla Turbo Gaming')
    $vDis.Add_Click({
        $S.Timer.Stop()
        $r = Msg "Vuoi disinstallare Turbo Gaming e rimettere tutte le impostazioni come prima?" 'YesNo' 'Question'
        if ([string]$r -eq 'Yes') {
            if ($S.InGioco) { Ferma-Gioco }
            Disinstalla-Tutto
            [void](Msg "Turbo Gaming è stato disinstallato. Riavvia il PC quando vuoi per completare.`n`nGrazie per averlo provato!`n—  $Sviluppatore")
            $S.Icona.Visible = $false
            [System.Windows.Forms.Application]::Exit()
        } else {
            $S.Timer.Start()
        }
    })

    $vEsci = $menu.Items.Add('Chiudi (ripartirà alla prossima accensione)')
    $vEsci.Add_Click({
        $S.Timer.Stop()
        if ($S.InGioco) { Ferma-Gioco }
        $S.Icona.Visible = $false
        [System.Windows.Forms.Application]::Exit()
    })

    $S.Icona.ContextMenuStrip = $menu
    $S.Icona.Add_DoubleClick({
        try { Crea-Rapporto $FileRapp } catch {}
        Start-Process notepad.exe -ArgumentList "`"$FileRapp`""
    })
    $S.Icona.Visible = $true

    $S.Timer = New-Object System.Windows.Forms.Timer
    $S.Timer.Interval = 4000
    $S.Timer.Add_Tick({ try { Controlla } catch { Log "Errore: $_" } })
    $S.Timer.Start()

    [System.Windows.Forms.Application]::Run()

    try { $S.Icona.Dispose() } catch {}
    try { $script:Mutex.ReleaseMutex() } catch {}
    Log 'Chiuso'
}

# ---------------------------------------------------------------------
#  AVVIO
# ---------------------------------------------------------------------
try {
    if ($Installa) {
        if (Assicura-Admin '-Installa') {
            [System.Windows.Forms.Application]::EnableVisualStyles()
            Mostra-Installer
        }
    } elseif ($Disinstalla) {
        if (Assicura-Admin '-Disinstalla') { Disinstalla-Guidata }
    } elseif ($Apri) {
        Apri-Pannello
    } else {
        Avvia-Tray
    }
} catch {
    Log "Errore grave: $_"
    if ($Installa -or $Disinstalla) { [void](Msg "Si è verificato un errore:`n`n$_" 'OK' 'Error') }
}

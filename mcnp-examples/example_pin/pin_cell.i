PWR Fuel Pin Cell Model
c ---------------------------------------------------------------------------
c Mirror of the deck rendered on https://reactormc.net/mcnp/example-pin
c Numbers come from src/data/mcnpPinThread.ts. Change them there, not here.
c
c Standard Westinghouse 17x17 geometry, 4.5 at% enriched UO2, room temperature
c ENDF/B-VII.0 data. The white cylindrical boundary plus two reflecting planes
c make this an infinite lattice, so the eigenvalue reported is k-infinity.
c
c Not verified by execution: there is no MCNP on the machine that maintains
c this repository. Card semantics follow the MCNP6.3.1 Theory & User Manual
c (LA-UR-24-24602 Rev. 1).
c ---------------------------------------------------------------------------
c ---- Cell Cards ----
c cell mat  density  surfaces        params
1  1  -10.4     -1  5 -6   imp:n=1  $ UO2 Fuel
2  2  -0.0001    1 -2  5 -6   imp:n=1  $ Helium Gap
3  3  -6.56      2 -3  5 -6   imp:n=1  $ Zircaloy-4 Cladding
4  4  -0.998     3 -4  5 -6   imp:n=1  $ Water Moderator
5  0            (4 : -5 : 6)  imp:n=0  $ Outside the cell

c ---- Surface Cards ----
1  cz  0.4096    $ Fuel Radius
2  cz  0.4178    $ Gap Outer Radius
3  cz  0.4750    $ Clad Outer Radius
+4 cz  0.7108    $ Cell boundary (+ = white; see notes)
*5 pz  0.0       $ Bottom of the slice (* = reflecting)
*6 pz  1.0       $ Top of the slice, 1 cm tall

c ---- Data Cards ----
c Materials  (positive fractions = atom, negative = weight)
m1   92235.70c   0.045    $ 4.5% enriched UO2 (atom fractions)
     92238.70c   0.955
     8016.70c    2.0
m2   2004.70c   1.0       $ Helium fill gas
c Cladding modelled as pure natural Zr; the 1.5 wt% Sn and trace Fe/Cr of real
c Zircaloy-4 are neglected. Density below is still the alloy's 6.56 g/cm3.
m3   40090.70c   0.5145   $ Zirconium, natural (atom fractions)
     40091.70c   0.1122
     40092.70c   0.1715
     40094.70c   0.1738
     40096.70c   0.0280
m4   1001.70c   2.0       $ Light water (atom ratios)
     8016.70c   1.0
mt4  lwtr.10t             $ S(a,b) thermal scattering

c kcode: neutrons/cycle  k-guess  skip  total
kcode 5000 1.0 50 250
ksrc  0 0 0.5             $ Mid-slice, not on a boundary

c Tallies
f4:n  1                   $ Track-length flux in fuel cell
e4    1e-9 1e-8 1e-7 1e-6 1e-5 1e-4 1e-3 1e-2
      0.1 1 2 3 4 5 6 7 8 9 10   $ Energy bin upper bounds (MeV)
f7:n  1                   $ Fission energy deposition in fuel

c Output control
prdmp  j  300  1  2

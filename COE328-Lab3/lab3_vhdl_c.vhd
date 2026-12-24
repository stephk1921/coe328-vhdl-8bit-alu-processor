LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

ENTITY lab3_vhdl_c IS
PORT (
A, B, C, D : IN STD_LOGIC ;
l0, l1, l2, l3 : OUT STD_LOGIC );
end lab3_vhdl_c;

ARCHITECTURE Behavior OF lab3_vhdl_c IS
BEGIN
l0 <= (not A and not D) or (not A and not B and C) or (B and not C);
l1 <= A or (not B and C and D) or (B and C and not D);
l2 <= (not C and not D) or (B and not D);
l3 <= B and C and D;
End Behavior;

LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

ENTITY stephaneKMAP IS
PORT (
binaryIN: IN STD_LOGIC_VECTOR(3 DOWNTO 0);
S : OUT STD_LOGIC_VECTOR(3 DOWNTO 0));
end stephaneKMAP;

ARCHITECTURE Behavior OF stephaneKMAP IS
	SIGNAL A, B, C, D : STD_LOGIC;
BEGIN
A <= binaryIn(3);
B <= binaryIn(2);
C <= binaryIn(1);
D <= binaryIn(0);

S(0) <= (not A and not D) or (not A and not B and C) or (B and not C);
S(1) <= A or (not B and C and D) or (B and C and not D);
S(2) <= (not C and not D) or (B and not D);
S(3) <= B and C and D;
End Behavior;

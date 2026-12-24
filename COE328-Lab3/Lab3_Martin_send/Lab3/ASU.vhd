LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;
ENTITY ASU IS
	PORT (Cin : IN STD_LOGIC;
	X,Y : IN STD_LOGIC_VECTOR(3 DOWNTO 0); --Sum/difference variables
	S : OUT STD_LOGIC_VECTOR(3 DOWNTO 0); --Result
	Cout, Overflow, SIGN : OUT STD_LOGIC); --Result sign, overflow, and sign true or false variables
END ASU;

ARCHITECTURE Behavior OF ASU IS
	SIGNAL Sum : STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL AddSub5 : STD_LOGIC_VECTOR(4 DOWNTO 0); --Indicate whether its an add or sub
	SIGNAL AddSub4 : STD_LOGIC_VECTOR(3 DOWNTO 0); --Indicate whether its an add or sub
	SIGNAL CoutVector : STD_LOGIC_VECTOR(3 DOWNTO 0); --Sign vector ([0;3])

BEGIN
	AddSub5 <= (others => Cin); --Init AddSub [0;4]
	AddSub4 <= (others => Cin); --Init AddSub [0;3]
	Sum <= (('0' & X) + (('0' & Y) XOR AddSub5) + Cin); -- Add overflow bit and convert Y to 2's if sub
	Cout <= Sum(4); --Find sign of result
	CoutVector <= (others => Sum(4)); --Init sign vector
	SIGN <= Cin AND Sum(4); --1 if negative
	S <= (Sum(3 DOWNTO 0) XOR (AddSub4 and CoutVector)) + (Cin AND Sum(4)); --2's complement conversion if overflow bit exists and its a substraction
	Overflow <= Sum(4) XOR X(3) XOR Y(3) XOR Sum (3);
END Behavior;
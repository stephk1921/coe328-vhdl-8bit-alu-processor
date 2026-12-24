LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

ENTITY ssegYN IS
	PORT(SIGN : IN STD_LOGIC;
	bed : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	leds, negLeds : OUT STD_LOGIC_VECTOR(1 TO 7));
END ssegYN;

ARCHITECTURE Behavior OF ssegYN IS
	SIGNAL Invert : STD_LOGIC_VECTOR(3 DOWNTO 0);
	SIGNAL Magnitude : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
	Invert <= (others => SIGN);
	Magnitude <= bed;

	PROCESS (Magnitude)
	BEGIN
		CASE Magnitude IS              
			WHEN "1111" => leds <= "0010001";
			WHEN "0000" => leds <= "0101011";
			WHEN others => leds <= "0000110";
		END CASE;
	END PROCESS;
END Behavior;
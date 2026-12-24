LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_unsigned.all;

ENTITY Y_Nseg7 IS
	PORT(SIGN : IN STD_LOGIC;
	bed : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	leds, negLeds : OUT STD_LOGIC_VECTOR(0 TO 6));
END Y_Nseg7;

ARCHITECTURE Behavior OF Y_Nseg7 IS
	SIGNAL Invert : STD_LOGIC_VECTOR(3 DOWNTO 0);
	SIGNAL Magnitude : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
	Invert <= (others => SIGN);
	Magnitude <= (bed XOR Invert) + SIGN;

	PROCESS (Magnitude)
	BEGIN
	
		CASE Magnitude IS --y-n
WHEN "0000" => leds <= "1101010";
WHEN "1111" => leds <= "1000100";
WHEN OTHERS => leds <= "1111111";
		END CASE;
	END PROCESS;
	PROCESS (SIGN)
	BEGIN
		CASE SIGN IS
			WHEN '1' => negLeds <= "0000001";
			WHEN OTHERS => negLeds <= "0000000";
		END CASE;
	END PROCESS;
END Behavior;
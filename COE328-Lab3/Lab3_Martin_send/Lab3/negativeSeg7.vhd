LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY negativeSeg7 IS
	PORT(SIGN : IN STD_LOGIC;
	leds : OUT STD_LOGIC_VECTOR(1 TO 7));
END negativeSeg7;

ARCHITECTURE Behavior OF negativeSeg7 IS
BEGIN
	PROCESS (SIGN)
	BEGIN
		CASE SIGN IS          --abcdefg
			WHEN '1' => leds <= "1111110";
			WHEN OTHERS => leds <= "1111111";
		END CASE;
	END PROCESS;
END Behavior;
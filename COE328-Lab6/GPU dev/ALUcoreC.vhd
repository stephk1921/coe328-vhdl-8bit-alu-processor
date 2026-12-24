library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;
entity ALUcoreC is
port( Clock : in std_logic; --input clock signal
      A,B : in unsigned(7 downto 0); --8-bit inputs from latches A and B
      student_id : in unsigned(3 downto 0); --4 bit student id from FSM
      OP : in unsigned(0 to 15); --16-bit selector for Operation from Decoder
      Neg: out std_logic; --is the result negative ? Set-ve bit output
      R1 : out unsigned(3 downto 0); -- lower 4-bits of 8-bit Result Output
      R2 : out unsigned(3 downto 0)); -- higher 4-bits of 8-bit Result Output
end ALUcoreC;
architecture calculation of ALUcoreC is --temporary signal declarations.
signal Reg1,Reg2,Result : unsigned(7 downto 0) := (others => '0');
signal Reg4 : unsigned (0 to 7);
signal SID : unsigned (0 to 3);
begin
Reg1 <= A; --temporarily store A in Reg1 local variable
Reg2 <= B; --temporarily store B in Reg2 local variable
SID  <= student_id;
process(Clock, OP)
	variable diff : unsigned(8 downto 0);
begin
    if(falling_edge(Clock)) THEN --Do the calculation @ positive edge of clock cycle.
        Neg<='0';
		  case OP is
            WHEN "0000000000000001" =>
									if (Reg2(7 downto 4) < student_id) or (Reg2(3 downto 0) < student_id) then
										 Result <= "11111111";   -- 'y': at least one digit of B is less than student_id
										 Neg <= '0';
									else
										 Result <= "00000000";   -- 'n': neither digit is less
										 Neg <= '0';
									end if;
            WHEN "0000000000000010" =>
									if (Reg2(7 downto 4) < student_id) or (Reg2(3 downto 0) < student_id) then
										 Result <= "11111111";   -- 'y': at least one digit of B is less than student_id
										 Neg <= '0';
									else
										 Result <= "00000000";   -- 'n': neither digit is less
										 Neg <= '0';
									end if;
            WHEN "0000000000000100" =>
									if (Reg2(7 downto 4) < student_id) or (Reg2(3 downto 0) < student_id) then
										 Result <= "11111111";   -- 'y': at least one digit of B is less than student_id
										 Neg <= '0';
									else
										 Result <= "00000000";   -- 'n': neither digit is less
										 Neg <= '0';
									end if;
            WHEN "0000000000001000" =>
									if (Reg2(7 downto 4) < student_id) or (Reg2(3 downto 0) < student_id) then
										 Result <= "11111111";   -- 'y': at least one digit of B is less than student_id
										 Neg <= '0';
									else
										 Result <= "00000000";   -- 'n': neither digit is less
										 Neg <= '0';
									end if;
            WHEN "0000000000010000" =>
									if (Reg2(7 downto 4) < student_id) or (Reg2(3 downto 0) < student_id) then
										 Result <= "11111111";   -- 'y': at least one digit of B is less than student_id
										 Neg <= '0';
									else
										 Result <= "00000000";   -- 'n': neither digit is less
										 Neg <= '0';
									end if;
            WHEN "0000000000100000" =>
									if (Reg2(7 downto 4) < student_id) or (Reg2(3 downto 0) < student_id) then
										 Result <= "11111111";   -- 'y': at least one digit of B is less than student_id
										 Neg <= '0';
									else
										 Result <= "00000000";   -- 'n': neither digit is less
										 Neg <= '0';
									end if;
            WHEN "0000000001000000" =>
									if (Reg2(7 downto 4) < student_id) or (Reg2(3 downto 0) < student_id) then
										 Result <= "11111111";   -- 'y': at least one digit of B is less than student_id
										 Neg <= '0';
									else
										 Result <= "00000000";   -- 'n': neither digit is less
										 Neg <= '0';
									end if;
            WHEN "0000000010000000" =>
									if (Reg2(7 downto 4) < student_id) or (Reg2(3 downto 0) < student_id) then
										 Result <= "11111111";   -- 'y': at least one digit of B is less than student_id
										 Neg <= '0';
									else
										 Result <= "00000000";   -- 'n': neither digit is less
										 Neg <= '0';
									end if;
									
            WHEN "0000000100000000" =>
									if (Reg2(7 downto 4) < student_id) or (Reg2(3 downto 0) < student_id) then
										 Result <= "11111111";   -- 'y': at least one digit of B is less than student_id
										 Neg <= '0';
									else
										 Result <= "00000000";   -- 'n': neither digit is less
										 Neg <= '0';
									end if;
            WHEN OTHERS =>
                            null; --Don't care, do nothing
        end case;
    end if;
end process;
R1 <= Result(3 downto 0); --Since the output seven segments can
R2 <= Result(7 downto 4); -- only 4-bits, split the 8-bit to two 4-bits.
end calculation;
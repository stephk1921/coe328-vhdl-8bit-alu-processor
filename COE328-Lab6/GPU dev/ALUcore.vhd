library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;
entity ALUcore is
port( Clock : in std_logic; --input clock signal
      A,B : in unsigned(7 downto 0); --8-bit inputs from latches A and B
      student_id : in unsigned(3 downto 0); --4 bit student id from FSM
      OP : in unsigned(0 to 15); --16-bit selector for Operation from Decoder
      Neg: out std_logic; --is the result negative ? Set-ve bit output
      R1 : out unsigned(3 downto 0); -- lower 4-bits of 8-bit Result Output
      R2 : out unsigned(3 downto 0)); -- higher 4-bits of 8-bit Result Output
end ALUcore;
architecture calculation of ALUcore is --temporary signal declarations.
signal Reg1,Reg2,Result : unsigned(7 downto 0) := (others => '0');
signal Reg4 : unsigned (0 to 7);
begin
Reg1 <= A; --temporarily store A in Reg1 local variable
Reg2 <= B; --temporarily store B in Reg2 local variable
process(Clock, OP)
	variable diff : unsigned(8 downto 0);
begin
    if(falling_edge(Clock)) THEN --Do the calculation @ positive edge of clock cycle.
        Neg<='0';
		  case OP is
            WHEN "0000000000000001" =>
									Result <= Reg1 + Reg2; --Do Addition for Reg1 and Reg2
            WHEN "0000000000000010" =>
									Diff := ('0' & Reg1) + ('1' & (not Reg2) + 1); --Do difference for reg1 and 2
									Result <= Diff(7 downto 0);
									Neg <= Diff(8);
            WHEN "0000000000000100" =>
									Result <= not Reg1; --Do Inverse
            WHEN "0000000000001000" =>
                           Result <= Reg1 nand Reg2; --Do Boolean NAND
            WHEN "0000000000010000" =>
                           Result <= Reg1 nor Reg2; --Do Boolean NOR
            WHEN "0000000000100000" =>
                           Result <= Reg1 and Reg2;--Do Boolean AND
            WHEN "0000000001000000" =>
                           Result <= Reg1 xor Reg2; --Do Boolean XOR
            WHEN "0000000010000000" =>
                           Result <= Reg1 or Reg2; --Do Boolean OR
            WHEN "0000000100000000" =>
                           Result <= Reg1 xnor Reg2; --Do Boolean XNOR
            WHEN OTHERS =>
                            null; --Don't care, do nothing
        end case;
    end if;
end process;
R1 <= Result(3 downto 0); --Since the output seven segments can
R2 <= Result(7 downto 4); -- only 4-bits, split the 8-bit to two 4-bits.
end calculation;
LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;


ENTITY decoder IS
    PORT (
        bcdIN  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
        hexOUT: OUT STD_LOGIC_VECTOR(6 DOWNTO 0)
    );
END ENTITY decoder;

ARCHITECTURE decode_arch OF decoder IS
BEGIN
    PROCESS (bcdIN)
    BEGIN
        -- Assuming COMMON ANODE display (Active-low: '0' = ON)
        CASE bcdIN IS
            WHEN "0000" => hexOUT <= "1000000"; -- 0
            WHEN "0001" => hexOUT <= "1111001"; -- 1
            WHEN "0010" => hexOUT <= "0100100"; -- 2
            WHEN "0011" => hexOUT <= "0110000"; -- 3
            WHEN "0100" => hexOUT <= "0011001"; -- 4
            WHEN "0101" => hexOUT <= "0001010"; -- 5
            WHEN "0110" => hexOUT <= "0000010"; -- 6
            WHEN "0111" => hexOUT <= "1111000"; -- 7
            WHEN "1000" => hexOUT <= "0000000"; -- 8
            WHEN "1001" => hexOUT <= "0010000"; -- 9
            WHEN OTHERS => hexOUT <= "1111111"; -- Error/Blank
        END CASE;
    END PROCESS;
END ARCHITECTURE decode_arch;
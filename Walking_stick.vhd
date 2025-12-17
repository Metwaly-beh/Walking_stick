library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

package walkingstick_pkg is
    component digital_clock is
        Port (
            clk   : in  STD_LOGIC;
            reset : in  STD_LOGIC;   -- active low reset
            hours   : out INTEGER range 0 to 23;
            minutes : out INTEGER range 0 to 59;
            seconds : out INTEGER range 0 to 59
        );
    end component;
end package walkingstick_pkg;


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use work.walkingstick_pkg.all;

ENTITY walkingstick IS
PORT (
    touchsensor: IN Std_logic;
    buzzer: OUT std_logic;
    irsensor: IN Std_logic;
    motor: OUT std_logic;
    switch: IN std_logic;
    status_led: OUT STD_LOGIC;
    warning_led: OUT STD_LOGIC;
    drop_led: OUT STD_LOGIC;
    clk: IN std_logic;
    reset: IN std_logic;
    clock_hours: OUT INTEGER range 0 to 23;
    clock_minutes: OUT INTEGER range 0 to 59;
    clock_seconds: OUT INTEGER range 0 to 59
);
END walkingstick;

Architecture arch of walkingstick IS
     component digital_clock is
        Port (
            clk   : in  STD_LOGIC;
            reset : in  STD_LOGIC;
            hours   : out INTEGER range 0 to 23;
            minutes : out INTEGER range 0 to 59;
            seconds : out INTEGER range 0 to 59
        );
    end component;

    SIGNAL blink: std_logic := '0';
    SIGNAL drop_blink_enable: std_logic := '0';
    SIGNAL warning_blink_enable: std_logic := '0';
    
BEGIN
    my_clock: digital_clock port map (
        clk => clk,
        reset => reset,
        hours => clock_hours,
        minutes => clock_minutes,
        seconds => clock_seconds
    );
       
    -- Main control process
    Process(irsensor, switch, touchsensor)
    Begin
	 IF switch ='1' then
            status_led <= '1';
            
            -- Touch sensor logic
            IF touchsensor = '1' then
                buzzer <= '0';
                drop_blink_enable <= '0';  -- Disable blinking
            ELSE 
                buzzer <= '1';
                drop_blink_enable <= '1';  -- Enable blinking
            END IF;
            
            -- IR sensor logic  
            IF irsensor = '1' then
                motor <= '0';
                warning_blink_enable <= '0';  -- Disable blinking
            ELSE 
                motor <= '1';
                warning_blink_enable <= '1';  -- Enable blinking
            END IF;
            
        else  -- switch = '0'
            motor <= '0';
            buzzer <= '0';
            status_led <= '0';
            drop_blink_enable <= '0';
            warning_blink_enable <= '0';
        end if;
    end process;
    
    -- Clock process ONLY for blink generation
    PROCESS(clk)
    BEGIN
        IF rising_edge(clk) THEN
            blink <= NOT blink;
        END IF;
    END PROCESS;
    
    drop_led <= blink AND drop_blink_enable;
    warning_led <= blink AND warning_blink_enable;
    
END arch;
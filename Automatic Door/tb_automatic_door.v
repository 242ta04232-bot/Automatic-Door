`timescale 1ns/1ps

module tb_automatic_door;

    reg CLK;
    reg RESET;
    reg SENSOR;

    wire DOOR_OPEN;
    wire DOOR_CLOSED;

    // Instantiate automatic door
    automatic_door uut (
        .CLK(CLK),
        .RESET(RESET),
        .SENSOR(SENSOR),
        .DOOR_OPEN(DOOR_OPEN),
        .DOOR_CLOSED(DOOR_CLOSED)
    );

    // Clock generation
    always #5 CLK = ~CLK;

    initial begin

        // Generate waveform
        $dumpfile("simulation/waveform.vcd");
        $dumpvars(0, tb_automatic_door);

        // Display simulation values
        $monitor("Time=%0t | RESET=%b | SENSOR=%b | DOOR_OPEN=%b | DOOR_CLOSED=%b",
                 $time, RESET, SENSOR, DOOR_OPEN, DOOR_CLOSED);

        // Initial values
        CLK = 0;
        RESET = 1;
        SENSOR = 0;

        // Reset system
        #10;
        RESET = 0;

        // Person not detected
        SENSOR = 0;
        #10;

        // Person detected
        SENSOR = 1;
        #20;

        // Person still present
        SENSOR = 1;
        #20;

        // Person leaves
        SENSOR = 0;
        #20;

        // Door remains closed
        SENSOR = 0;
        #20;

        $display("Simulation completed successfully.");

        $finish;
    end

endmodule
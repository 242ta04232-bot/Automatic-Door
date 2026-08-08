module automatic_door (
    input  wire CLK,
    input  wire RESET,
    input  wire SENSOR,
    output reg  DOOR_OPEN,
    output reg  DOOR_CLOSED
);

    // State definitions
    parameter CLOSED  = 2'b00;
    parameter OPENING = 2'b01;
    parameter OPEN    = 2'b10;

    reg [1:0] state;
    reg [1:0] next_state;

    // State register
    always @(posedge CLK or posedge RESET) begin
        if (RESET)
            state <= CLOSED;
        else
            state <= next_state;
    end

    // Next-state logic
    always @(*) begin
        case (state)

            CLOSED: begin
                if (SENSOR)
                    next_state = OPENING;
                else
                    next_state = CLOSED;
            end

            OPENING: begin
                next_state = OPEN;
            end

            OPEN: begin
                if (SENSOR)
                    next_state = OPEN;
                else
                    next_state = CLOSED;
            end

            default: begin
                next_state = CLOSED;
            end

        endcase
    end

    // Output logic
    always @(*) begin
        DOOR_OPEN   = 1'b0;
        DOOR_CLOSED = 1'b0;

        case (state)

            CLOSED: begin
                DOOR_CLOSED = 1'b1;
            end

            OPENING: begin
                DOOR_OPEN = 1'b1;
            end

            OPEN: begin
                DOOR_OPEN = 1'b1;
            end

            default: begin
                DOOR_CLOSED = 1'b1;
            end

        endcase
    end

endmodule
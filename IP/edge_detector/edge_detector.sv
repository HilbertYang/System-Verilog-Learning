module edge_detector (
    input  logic clk,
    input  logic rst_n,
    input  logic sig_in,
    output logic rise_pulse,
    output logic fall_pulse
);

  logic d_reg;
  logic rise_pulse_next, fall_pulse_next;
  assign fall_pulse_next = (!sig_in && d_reg) ? 1 : 0;
  assign rise_pulse_next = (sig_in && !d_reg) ? 1 : 0;

  always@(posedge clk)begin
    if(!rst_n)begin
      rise_pulse <= '0;
      fall_pulse <= '0;
      d_reg <= '0;
    end else begin
      d_reg <= sig_in;
      rise_pulse <= rise_pulse_next;
      fall_pulse <= fall_pulse_next;

    end
  end
endmodule

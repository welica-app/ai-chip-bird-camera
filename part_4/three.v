// Keeps one column of three whole numbers. Fetches two columns for each point.
module filter(
  input clk, input reset, input [7:0] width, input [7:0] height,
  output read, output [7:0] read_row, output [7:0] read_col, input [7:0] number,
  output send, output [7:0] value);

  reg [7:0] middle [0:2];    // the kept column
  reg [7:0] row, col;        // where the chip is in the picture
  reg [1:0] down;            // which number of the column comes next
  reg right;                 // 1: fetch from column col. 0: from column col - 2
  reg sending, done;
  reg [15:0] total;

  assign read     = !reset && !sending && !done;
  assign read_row = row + down;
  assign read_col = right ? col : col - 2;
  assign send     = sending;
  assign value    = total / 16;
  wire [1:0] weight = (down == 1) ? 2 : 1;

  always @(posedge clk)
    if (reset) begin
      row <= 0; col <= 1; right <= 1; down <= 0;
      sending <= 0; done <= 0; total <= 0;
    end
    else if (read && !right) begin             // fetch a number on the left
      total <= total + weight * number;
      right <= 1;
    end
    else if (read) begin                       // fetch a number on the right
      total <= total + weight * (2 * middle[down] + number);
      middle[down] <= number;
      if (col >= 2) right <= 0;
      if (down != 2) down <= down + 1;
      else begin                               // the column is finished
        down <= 0;
        if (col >= 2) sending <= 1;
        else begin total <= 0; col <= 2; right <= 0; end
      end
    end
    else if (sending) begin                    // send one finished point
      sending <= 0; total <= 0;
      if (col != width - 1) col <= col + 1;    // the next point in this row
      else begin                               // the next row
        col <= 2;
        if (row == height - 3) done <= 1; else row <= row + 1;
      end
    end
endmodule

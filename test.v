// Runs the chip on one picture and holds every point against the rule.
// You do not have to read or change this file. README.md has the commands.
module test;
  reg clk = 0, reset = 1;
  reg [7:0] picture [0:65535];     // the main memory: the picture as numbers
  reg [7:0] made [0:65535];        // the new picture
  reg [7:0] width, height;
  wire read, send;
  wire [7:0] read_row, read_col, value;
  wire [7:0] number = picture[0 + read_row * width + read_col];
  filter chip(clk, reset, width, height, read, read_row, read_col, number, send, value);
  always #5 clk = ~clk;

  integer f, i, r, c, w, h, all, x, right, far, scale, side, from;
  integer points = 0, wrong = 0, reads = 0, ticks = 0, most = 0;
  integer first_tick = 0, first_row = 0, first_col = 0, first_got = 0, first_right = 0;
  reg trace;
  reg [8*200:1] name;

  function integer px(input integer a, input integer b); px = picture[a * w + b]; endfunction
  function integer rule(input integer a, input integer b);
    rule = (    px(a, b)     + 2 * px(a, b + 1)     +     px(a, b + 2)
          + 2 * px(a + 1, b) + 4 * px(a + 1, b + 1) + 2 * px(a + 1, b + 2)
          +     px(a + 2, b) + 2 * px(a + 2, b + 1) +     px(a + 2, b + 2)) / 16;
  endfunction

  initial begin
    if (!$value$plusargs("picture=%s", name)) name = "pictures/first.txt";
    trace = $value$plusargs("trace=%d", from);
    f = $fopen(name, "r");
    if (f == 0) begin $display("There is no picture %0s. Check the name.", name); $finish(0); end
    else begin
      if ($fscanf(f, "%d %d", w, h) != 2) w = 0;
      if (w < 3 || h < 3 || w > 200 || h > 200) begin $display("The first line of %0s must be the width and the height, from 3 to 200.", name); $finish(0); end
      else begin
        all = 0;
        for (i = 0; i < w * h; i = i + 1)
          if ($fscanf(f, "%d", x) == 1) begin if (x >= 0 && x <= 255) begin picture[i] = x; all = all + 1; end end
        if ($fscanf(f, "%d", x) == 1) all = all + 1;
        $fclose(f);
        if (all != w * h) begin $display("%0s needs %0d rows of %0d numbers, each from 0 to 255. Count them again.", name, h, w); $finish(0); end
        else run;
      end
    end
  end

  task run; begin
    width = w; height = h; r = 0; c = 0;
    if (trace) $display("");
    @(negedge clk); @(negedge clk) reset = 0;
    while (points < (w - 2) * (h - 2) && ticks < 12 * w * h) begin
      @(posedge clk); ticks = ticks + 1;
      if (read) begin
        reads = reads + 1;
        if (trace && ticks >= from && ticks < from + 20)
          $display("tick %4d  reads row %0d, column %0d: %3d    total before: %0d", ticks, read_row, read_col, number, chip.total);
      end
      if (send) begin
        right = rule(r, c); made[points] = value; points = points + 1;
        if (trace && ticks >= from && ticks < from + 20)
          $display("tick %4d  sends point row %0d, column %0d: %0d    right: %0d%0s", ticks, r, c, value, right, value === right ? "" : "  WRONG");
        if (value !== right) begin
          wrong = wrong + 1; far = value > right ? value - right : right - value; if (far > most) most = far;
          if (wrong == 1) begin first_tick = ticks; first_row = r; first_col = c; first_got = value; first_right = right; end
        end
        if (c == w - 3) begin c = 0; r = r + 1; end else c = c + 1;
      end
    end
    if (points < (w - 2) * (h - 2)) $display("The chip stopped or got lost: it sent %0d of %0d points.", points, (w - 2) * (h - 2));
    else report;
    $finish(0);
  end endtask

  task report; begin
    if (w <= 14 && !trace) begin
      $display("\nThe new picture. A star marks a wrong point.\n");
      $write("column "); for (c = 0; c < w - 2; c = c + 1) $write("%4d ", c); $display("");
      for (r = 0; r < h - 2; r = r + 1) begin
        $write("row %2d ", r);
        for (c = 0; c < w - 2; c = c + 1) $write("%4d%0s", made[r * (w - 2) + c], made[r * (w - 2) + c] === rule(r, c) ? " " : "*");
        $display("");
      end
    end
    $display("\n%0s, %0d wide and %0d high", name, w, h);
    $display("wrong points: %0d of %0d", wrong, points);
    if (wrong > 0) begin
      $display("first wrong:  tick %0d, row %0d, column %0d. The chip says %0d, right is %0d", first_tick, first_row, first_col, first_got, first_right);
      $display("furthest off: %0d", most);
    end
    $display("reads:        %0d", reads);
    $display("ticks:        %0d", ticks);
    if (w == 160 && h == 120) $display("one battery:  %0d days, at 300 pictures a day", 5000000000.0 / (300.0 * reads) - 0.5);
    draw;
  end endtask

  task four(input [31:0] v); $fwrite(f, "%c%c%c%c", v[7:0], v[15:8], v[23:16], v[31:24]); endtask
  task draw; begin                 // saves the new picture, made larger, as an image
    f = $fopen("picture.bmp", "wb");
    if (f == 0) $display("Close picture.bmp and run again.");
    else begin
      scale = 640 / w; side = (w - 2) * scale; i = ((side + 3) / 4) * 4;
      $fwrite(f, "BM"); four(1078 + i * (h - 2) * scale); four(0); four(1078); four(40); four(side); four(-(h - 2) * scale);
      $fwrite(f, "%c%c%c%c", 8'd1, 8'd0, 8'd8, 8'd0); four(0); four(i * (h - 2) * scale); four(0); four(0); four(0); four(0);
      for (x = 0; x < 256; x = x + 1) $fwrite(f, "%c%c%c%c", x[7:0], x[7:0], x[7:0], 8'd0);
      for (r = 0; r < (h - 2) * scale; r = r + 1)
        for (c = 0; c < i; c = c + 1) $fwrite(f, "%c", c < side ? made[(r / scale) * (w - 2) + c / scale] : 8'd0);
      $fclose(f);
      $display("saved:        picture.bmp");
    end
  end endtask
endmodule

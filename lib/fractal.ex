alias Vix.Vips.Image, as: Vimage
alias Vix.Vips.Operation, as: Vops

defmodule Fractal do

    @min_x -2.0
    @min_y -2.0
    @max_x 2.0
    @max_y 2.0
    @height 1024
    @width 1024
    @escape_iter 100
    @escape_value 2
    @workers 50000

    defp mandelbrot?(x, y) do
        mandelbrot?(0, 0, x, y, @escape_iter)
    end

    defp mandelbrot?(_zx, _zy, _cx, _cy, 0), do: <<0, 0, 139>>

    defp mandelbrot?(zx, zy, cx, cy, iter) do
        nx = zx * zx - zy * zy + cx
        ny = 2.0 * zx * zy + cy
        if :math.sqrt(nx * nx + ny * ny) > @escape_value do
            <<211, 211, 211>>
        else
            mandelbrot?(nx, ny, cx, cy, iter - 1)
        end
    end

    def draw_mandelbrot() do
        IO.puts("Creating Point List")
        delta_y = (@max_y - @min_y) / @height
        delta_x = (@max_x - @min_x) / @width
        rows = for i <- 0..(@height-1) do
            @min_y + i * delta_y
        end
        cols = for i <- 0..(@width-1) do
            @min_x + i * delta_x
        end
        points = for y <- rows, x <- cols, do: {x, y}
        chunks = Enum.chunk_every(points, @workers)

        IO.puts("Starting Processes")
        server = self()
        processes = Enum.map(chunks, fn chunk -> spawn(fn -> draw_mandelbrot_work(server, chunk) end) end)
        pixels = wait_processes?(processes, [])
        IO.puts("Generating Picture")
        bin = IO.iodata_to_binary(pixels)
        {:ok, img} = Vimage.new_from_binary(bin, @width, @height, 3, :VIPS_FORMAT_UCHAR)
        :ok = Vops.pngsave(img, "fractal.png")
    end

    defp wait_processes?([], all_pixels) do
        all_pixels
    end

    defp wait_processes?([process|rest], all_pixels) do
      receive do
        {:done, ^process, pixels} ->
            wait_processes?(rest, all_pixels++pixels)
      end
    end

    defp draw_mandelbrot_work(server, points) do
        pixels = Enum.map(points, fn {x, y} -> mandelbrot?(x,y) end)
        send(server, {:done, self(), pixels})
    end
    def main() do
        Fractal.draw_mandelbrot()
    end


end

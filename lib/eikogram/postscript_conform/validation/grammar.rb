# frozen_string_literal: true

require "eikogram/postscript"

module Eikogram
  module PostscriptConform
    module Validation
      # Converts Ruby parse failures or native PARG failures into diagnostics.
      module Grammar
        # The format model's source layer: the lens reads PostScript through
        # the format model, never parses on its own.
        SOURCE = Eikogram::Postscript::Source
        PARSE_ERROR = Eikogram::Postscript::ParseError
        private_constant :SOURCE, :PARSE_ERROR

        class << self
          def check(source, engine: :ruby)
            source = source.to_s
            if engine == :auto
              engine = SOURCE::NativeEngine.available? ? :native : :ruby
            end
            return native_check(source) if engine == :native

            SOURCE.parse(source, engine: engine)
            []
          rescue PARSE_ERROR => e
            line, column = e.source_position
            [Diagnostic.new(code: :syntax, kind: :grammar, severity: :error,
                            message: e.message, line: line, column: column,
                            offset: byte_offset(source, line, column),
                            rule: nil, expected: [])]
          end

          private

          def native_check(source)
            bytes = source.b
            input = SOURCE::NativeLexer::Input.new(bytes)
            failure = SOURCE::NativeEngine.diagnose(input.text)
            return [] unless failure

            offset = input.offset(failure[:offset]) if failure[:offset]
            line, column = position(bytes, offset) if offset
            [Diagnostic.new(code: :syntax, kind: :grammar, severity: :error,
                            message: failure[:message], offset: offset,
                            line: line, column: column, rule: failure[:rule],
                            expected: failure[:expected])]
          end

          def position(bytes, offset)
            SOURCE::NativeLexer::Lines.new(bytes).position(offset)
          end

          # The byte offset of a 1-based line and column. Lines#position maps
          # an offset to [line, column] using the format model's own line
          # convention, so invert it rather than duplicate that convention.
          def byte_offset(source, line, column)
            return unless line && column

            bytes = source.b
            lines = SOURCE::NativeLexer::Lines.new(bytes)
            line_start(lines, bytes.bytesize, line) + column - 1
          end

          def line_start(lines, size, line)
            low = 0
            high = size
            while low < high
              mid = (low + high) / 2
              if lines.position(mid)[0] < line
                low = mid + 1
              else
                high = mid
              end
            end
            low
          end
        end
      end
    end
  end
end

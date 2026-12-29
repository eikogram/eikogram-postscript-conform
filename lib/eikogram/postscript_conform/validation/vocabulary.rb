# frozen_string_literal: true

module Eikogram
  module PostscriptConform
    module Validation
      # Finds names absent from the vocabulary and the program's def bindings.
      # This is a static check: bindings anywhere in the body are considered,
      # without simulating execution or dictionary scope.
      module Vocabulary
        class << self
          def unknown_names(program)
            names = {}
            bindings = {}
            program.body.each { |node| walk(node, names, bindings) }
            names.keys.reject { |name| bindings.key?(name) }.freeze
          end

          private

          def walk(node, names, bindings)
            case node
            when Eikogram::Postscript::Model::UnknownOperator
              unless Eikogram::Postscript::Model::Vocabulary.entry(node.keyword)
                names[node.keyword] = true
              end
            when Eikogram::Postscript::Model::Operators::Dictionary::Def
              key = node.key
              if key.is_a?(Eikogram::Postscript::Model::Literals::Name)
                bindings[key.value] = true
              end
            else
              children(node).each { |child| walk(child, names, bindings) }
            end
          end

          def children(node)
            case node
            when Eikogram::Postscript::Model::Literals::Procedure
              node.body
            when Eikogram::Postscript::Model::Literals::ArrayLiteral
              node.elements
            when Eikogram::Postscript::Model::Literals::Dictionary
              node.entries.to_a.flatten(1)
            else []
            end
          end
        end
      end
    end
  end
end

import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesPropertyField: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String

        public init(name: String, value: String) {
            self.name = name
            self.value = value
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesLogicalOperatorOrOperator: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesLogicalOperatorOrOperator.Tag

        public init() {
            self.tag = .orOperator
        }

        private init(tag: Dropbox.FilePropertiesLogicalOperatorOrOperator.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesLogicalOperatorOrOperator.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesLogicalOperatorOrOperator {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orOperator = "or_operator"
    }
}

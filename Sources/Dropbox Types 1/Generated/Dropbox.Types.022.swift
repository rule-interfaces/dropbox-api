import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesPropertiesSearchModeFieldName: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesPropertiesSearchModeFieldName.Tag
        public var fieldName: String

        public init(fieldName: String) {
            self.fieldName = fieldName
            self.tag = .fieldName
        }

        private init(tag: Dropbox.FilePropertiesPropertiesSearchModeFieldName.Tag, fieldName: String) {
            self.tag = tag
            self.fieldName = fieldName
        }
    }
}

extension Dropbox.FilePropertiesPropertiesSearchModeFieldName.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesPropertiesSearchModeFieldName {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fieldName = "field_name"
    }
}

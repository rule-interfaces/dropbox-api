import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesPropertyFieldTemplatePropertyTypeString: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesPropertyFieldTemplatePropertyTypeString.Tag

        public init() {
            self.tag = .string
        }

        private init(tag: Dropbox.FilePropertiesPropertyFieldTemplatePropertyTypeString.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesPropertyFieldTemplatePropertyTypeString.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesPropertyFieldTemplatePropertyTypeString {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

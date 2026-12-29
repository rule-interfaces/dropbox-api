import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesInvalidPropertyGroupErrorRestrictedContent: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorRestrictedContent.Tag

        public init() {
            self.tag = .restrictedContent
        }

        private init(tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorRestrictedContent.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorRestrictedContent.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorRestrictedContent {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restrictedContent = "restricted_content"
    }
}

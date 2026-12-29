import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesInvalidPropertyGroupErrorPropertyFieldTooLarge: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorPropertyFieldTooLarge.Tag

        public init() {
            self.tag = .propertyFieldTooLarge
        }

        private init(tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorPropertyFieldTooLarge.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorPropertyFieldTooLarge.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorPropertyFieldTooLarge {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case propertyFieldTooLarge = "property_field_too_large"
    }
}

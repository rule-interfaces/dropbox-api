import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesInvalidPropertyGroupErrorDuplicatePropertyGroups: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorDuplicatePropertyGroups.Tag

        public init() {
            self.tag = .duplicatePropertyGroups
        }

        private init(tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorDuplicatePropertyGroups.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorDuplicatePropertyGroups.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorDuplicatePropertyGroups {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duplicatePropertyGroups = "duplicate_property_groups"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesInvalidPropertyGroupErrorPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorPath.Tag
        public var path: Dropbox.FilePropertiesLookupError

        public init(path: Dropbox.FilePropertiesLookupError) {
            self.path = path
            self.tag = .path
        }

        private init(tag: Dropbox.FilePropertiesInvalidPropertyGroupErrorPath.Tag, path: Dropbox.FilePropertiesLookupError) {
            self.tag = tag
            self.path = path
        }
    }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesInvalidPropertyGroupErrorPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case path
    }
}

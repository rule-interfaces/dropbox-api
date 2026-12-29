import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesLookupErrorMalformedPath: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesLookupErrorMalformedPath.Tag
        public var malformedPath: String

        public init(malformedPath: String) {
            self.malformedPath = malformedPath
            self.tag = .malformedPath
        }

        private init(tag: Dropbox.FilePropertiesLookupErrorMalformedPath.Tag, malformedPath: String) {
            self.tag = tag
            self.malformedPath = malformedPath
        }
    }
}

extension Dropbox.FilePropertiesLookupErrorMalformedPath.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesLookupErrorMalformedPath {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case malformedPath = "malformed_path"
    }
}

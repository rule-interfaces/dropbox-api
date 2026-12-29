import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesLookupErrorNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesLookupErrorNotFound.Tag

        public init() {
            self.tag = .notFound
        }

        private init(tag: Dropbox.FilePropertiesLookupErrorNotFound.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesLookupErrorNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesLookupErrorNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notFound = "not_found"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesLookupErrorNotFile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilePropertiesLookupErrorNotFile.Tag

        public init() {
            self.tag = .notFile
        }

        private init(tag: Dropbox.FilePropertiesLookupErrorNotFile.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilePropertiesLookupErrorNotFile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilePropertiesLookupErrorNotFile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notFile = "not_file"
    }
}

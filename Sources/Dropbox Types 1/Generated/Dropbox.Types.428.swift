import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLookupErrorNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLookupErrorNotFound.Tag

        public init() {
            self.tag = .notFound
        }

        private init(tag: Dropbox.FilesLookupErrorNotFound.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLookupErrorNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLookupErrorNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notFound = "not_found"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLookupErrorNotFile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesLookupErrorNotFile.Tag

        public init() {
            self.tag = .notFile
        }

        private init(tag: Dropbox.FilesLookupErrorNotFile.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesLookupErrorNotFile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesLookupErrorNotFile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notFile = "not_file"
    }
}

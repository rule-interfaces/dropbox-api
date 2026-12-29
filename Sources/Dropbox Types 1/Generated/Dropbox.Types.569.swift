import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionLookupErrorNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionLookupErrorNotFound.Tag

        public init() {
            self.tag = .notFound
        }

        private init(tag: Dropbox.FilesUploadSessionLookupErrorNotFound.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionLookupErrorNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionLookupErrorNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notFound = "not_found"
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionAppendBatchEntryErrorNotFound: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionAppendBatchEntryErrorNotFound.Tag

        public init() {
            self.tag = .notFound
        }

        private init(tag: Dropbox.FilesUploadSessionAppendBatchEntryErrorNotFound.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionAppendBatchEntryErrorNotFound.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionAppendBatchEntryErrorNotFound {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notFound = "not_found"
    }
}

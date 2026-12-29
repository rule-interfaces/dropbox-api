import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishErrorContentHashMismatch: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishErrorContentHashMismatch.Tag

        public init() {
            self.tag = .contentHashMismatch
        }

        private init(tag: Dropbox.FilesUploadSessionFinishErrorContentHashMismatch.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionFinishErrorContentHashMismatch.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishErrorContentHashMismatch {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentHashMismatch = "content_hash_mismatch"
    }
}

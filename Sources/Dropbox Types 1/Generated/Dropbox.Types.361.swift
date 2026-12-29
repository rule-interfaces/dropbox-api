import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionAppendBatchEntryErrorClosed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionAppendBatchEntryErrorClosed.Tag

        public init() {
            self.tag = .closed
        }

        private init(tag: Dropbox.FilesUploadSessionAppendBatchEntryErrorClosed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionAppendBatchEntryErrorClosed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionAppendBatchEntryErrorClosed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case closed
    }
}

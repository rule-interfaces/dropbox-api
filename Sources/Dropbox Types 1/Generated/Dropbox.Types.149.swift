import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionAppendBatchResultEntrySuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionAppendBatchResultEntrySuccess.Tag

        public init() {
            self.tag = .success
        }

        private init(tag: Dropbox.FilesUploadSessionAppendBatchResultEntrySuccess.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FilesUploadSessionAppendBatchResultEntrySuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionAppendBatchResultEntrySuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}

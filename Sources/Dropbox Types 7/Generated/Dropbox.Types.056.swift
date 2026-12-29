import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionAppendBatchResultEntryFailure: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionAppendBatchResultEntryFailure.Tag
        public var failure: Dropbox.FilesUploadSessionAppendBatchEntryError

        public init(failure: Dropbox.FilesUploadSessionAppendBatchEntryError) {
            self.failure = failure
            self.tag = .failure
        }

        private init(tag: Dropbox.FilesUploadSessionAppendBatchResultEntryFailure.Tag, failure: Dropbox.FilesUploadSessionAppendBatchEntryError) {
            self.tag = tag
            self.failure = failure
        }
    }
}

extension Dropbox.FilesUploadSessionAppendBatchResultEntryFailure.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionAppendBatchResultEntryFailure {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failure
    }
}

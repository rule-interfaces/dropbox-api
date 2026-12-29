import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishBatchResultEntryFailure: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishBatchResultEntryFailure.Tag
        public var failure: Dropbox.FilesUploadSessionFinishError

        public init(failure: Dropbox.FilesUploadSessionFinishError) {
            self.failure = failure
            self.tag = .failure
        }

        private init(tag: Dropbox.FilesUploadSessionFinishBatchResultEntryFailure.Tag, failure: Dropbox.FilesUploadSessionFinishError) {
            self.tag = tag
            self.failure = failure
        }
    }
}

extension Dropbox.FilesUploadSessionFinishBatchResultEntryFailure.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishBatchResultEntryFailure {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failure
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteBatchResultEntryFailure: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesDeleteBatchResultEntryFailure.Tag
        public var failure: Dropbox.FilesDeleteError

        public init(failure: Dropbox.FilesDeleteError) {
            self.failure = failure
            self.tag = .failure
        }

        private init(tag: Dropbox.FilesDeleteBatchResultEntryFailure.Tag, failure: Dropbox.FilesDeleteError) {
            self.tag = tag
            self.failure = failure
        }
    }
}

extension Dropbox.FilesDeleteBatchResultEntryFailure.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesDeleteBatchResultEntryFailure {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failure
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchResultEntryFailure: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchResultEntryFailure.Tag
        public var failure: Dropbox.FilesRelocationBatchErrorEntry

        public init(failure: Dropbox.FilesRelocationBatchErrorEntry) {
            self.failure = failure
            self.tag = .failure
        }

        private init(tag: Dropbox.FilesRelocationBatchResultEntryFailure.Tag, failure: Dropbox.FilesRelocationBatchErrorEntry) {
            self.tag = tag
            self.failure = failure
        }
    }
}

extension Dropbox.FilesRelocationBatchResultEntryFailure.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchResultEntryFailure {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failure
    }
}

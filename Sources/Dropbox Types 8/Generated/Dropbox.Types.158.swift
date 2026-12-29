import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCreateFolderBatchResultEntryFailure: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesCreateFolderBatchResultEntryFailure.Tag
        public var failure: Dropbox.FilesCreateFolderEntryError

        public init(failure: Dropbox.FilesCreateFolderEntryError) {
            self.failure = failure
            self.tag = .failure
        }

        private init(tag: Dropbox.FilesCreateFolderBatchResultEntryFailure.Tag, failure: Dropbox.FilesCreateFolderEntryError) {
            self.tag = tag
            self.failure = failure
        }
    }
}

extension Dropbox.FilesCreateFolderBatchResultEntryFailure.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesCreateFolderBatchResultEntryFailure {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failure
    }
}

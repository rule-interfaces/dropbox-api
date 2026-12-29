import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCreateFolderBatchJobStatusComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesCreateFolderBatchJobStatusComplete.Tag
        public var entries: [Dropbox.FilesCreateFolderBatchResultEntry]

        public init(entries: [Dropbox.FilesCreateFolderBatchResultEntry]) {
            self.entries = entries
            self.tag = .complete
        }

        private init(tag: Dropbox.FilesCreateFolderBatchJobStatusComplete.Tag, entries: [Dropbox.FilesCreateFolderBatchResultEntry]) {
            self.tag = tag
            self.entries = entries
        }
    }
}

extension Dropbox.FilesCreateFolderBatchJobStatusComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesCreateFolderBatchJobStatusComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}

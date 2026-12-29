import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishBatchLaunchComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesUploadSessionFinishBatchLaunchComplete.Tag
        public var entries: [Dropbox.FilesUploadSessionFinishBatchResultEntry]

        public init(entries: [Dropbox.FilesUploadSessionFinishBatchResultEntry]) {
            self.entries = entries
            self.tag = .complete
        }

        private init(tag: Dropbox.FilesUploadSessionFinishBatchLaunchComplete.Tag, entries: [Dropbox.FilesUploadSessionFinishBatchResultEntry]) {
            self.tag = tag
            self.entries = entries
        }
    }
}

extension Dropbox.FilesUploadSessionFinishBatchLaunchComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesUploadSessionFinishBatchLaunchComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}

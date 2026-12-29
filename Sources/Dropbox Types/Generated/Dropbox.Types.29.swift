import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteBatchLaunchComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesDeleteBatchLaunchComplete.Tag
        public var entries: [Dropbox.FilesDeleteBatchResultEntry]

        public init(entries: [Dropbox.FilesDeleteBatchResultEntry]) {
            self.entries = entries
            self.tag = .complete
        }

        private init(tag: Dropbox.FilesDeleteBatchLaunchComplete.Tag, entries: [Dropbox.FilesDeleteBatchResultEntry]) {
            self.tag = tag
            self.entries = entries
        }
    }
}

extension Dropbox.FilesDeleteBatchLaunchComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesDeleteBatchLaunchComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}

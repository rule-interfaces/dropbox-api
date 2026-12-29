import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchLaunchComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchLaunchComplete.Tag
        public var entries: [Dropbox.FilesRelocationBatchResultData]

        public init(entries: [Dropbox.FilesRelocationBatchResultData]) {
            self.entries = entries
            self.tag = .complete
        }

        private init(tag: Dropbox.FilesRelocationBatchLaunchComplete.Tag, entries: [Dropbox.FilesRelocationBatchResultData]) {
            self.tag = tag
            self.entries = entries
        }
    }
}

extension Dropbox.FilesRelocationBatchLaunchComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchLaunchComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchResultEntrySuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesRelocationBatchResultEntrySuccess.Tag
        public var success: Dropbox.FilesMetadata

        public init(success: Dropbox.FilesMetadata) {
            self.success = success
            self.tag = .success
        }

        private init(tag: Dropbox.FilesRelocationBatchResultEntrySuccess.Tag, success: Dropbox.FilesMetadata) {
            self.tag = tag
            self.success = success
        }
    }
}

extension Dropbox.FilesRelocationBatchResultEntrySuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesRelocationBatchResultEntrySuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}

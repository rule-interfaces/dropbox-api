import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesDeleteBatchResultEntrySuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesDeleteBatchResultEntrySuccess.Tag
        public var metadata: Dropbox.FilesMetadata

        public init(metadata: Dropbox.FilesMetadata) {
            self.metadata = metadata
            self.tag = .success
        }

        private init(tag: Dropbox.FilesDeleteBatchResultEntrySuccess.Tag, metadata: Dropbox.FilesMetadata) {
            self.tag = tag
            self.metadata = metadata
        }
    }
}

extension Dropbox.FilesDeleteBatchResultEntrySuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesDeleteBatchResultEntrySuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}

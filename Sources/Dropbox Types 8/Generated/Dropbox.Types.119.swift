import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesGetThumbnailBatchResultEntrySuccess: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesGetThumbnailBatchResultEntrySuccess.Tag
        public var metadata: Dropbox.FilesFileMetadata
        public var thumbnail: String

        public init(metadata: Dropbox.FilesFileMetadata, thumbnail: String) {
            self.metadata = metadata
            self.thumbnail = thumbnail
            self.tag = .success
        }

        private init(tag: Dropbox.FilesGetThumbnailBatchResultEntrySuccess.Tag, metadata: Dropbox.FilesFileMetadata, thumbnail: String) {
            self.tag = tag
            self.metadata = metadata
            self.thumbnail = thumbnail
        }
    }
}

extension Dropbox.FilesGetThumbnailBatchResultEntrySuccess.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesGetThumbnailBatchResultEntrySuccess {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case success
    }
}

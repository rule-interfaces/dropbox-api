import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesGetThumbnailBatchResultEntryFailure: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FilesGetThumbnailBatchResultEntryFailure.Tag
        public var failure: Dropbox.FilesThumbnailError

        public init(failure: Dropbox.FilesThumbnailError) {
            self.failure = failure
            self.tag = .failure
        }

        private init(tag: Dropbox.FilesGetThumbnailBatchResultEntryFailure.Tag, failure: Dropbox.FilesThumbnailError) {
            self.tag = tag
            self.failure = failure
        }
    }
}

extension Dropbox.FilesGetThumbnailBatchResultEntryFailure.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FilesGetThumbnailBatchResultEntryFailure {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failure
    }
}

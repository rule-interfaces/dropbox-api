public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesGetThumbnailBatchResult: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesGetThumbnailBatchResultEntry]

        public init(entries: [Dropbox.FilesGetThumbnailBatchResultEntry]) {
            self.entries = entries
        }
    }
}

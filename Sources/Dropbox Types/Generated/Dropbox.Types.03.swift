public import Dropbox_Types_1
public import Dropbox_Types_8
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionFinishBatchResult: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesUploadSessionFinishBatchResultEntry]

        public init(entries: [Dropbox.FilesUploadSessionFinishBatchResultEntry]) {
            self.entries = entries
        }
    }
}

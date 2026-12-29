public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesLockFileBatchResult: Hashable, Sendable, JSON.Coded {
        public var entries: [Dropbox.FilesLockFileResultEntry]

        public init(entries: [Dropbox.FilesLockFileResultEntry]) {
            self.entries = entries
        }
    }
}

public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesRelocationBatchResultData: Hashable, Sendable, JSON.Coded {
        public var metadata: Dropbox.FilesMetadata

        public init(metadata: Dropbox.FilesMetadata) {
            self.metadata = metadata
        }
    }
}

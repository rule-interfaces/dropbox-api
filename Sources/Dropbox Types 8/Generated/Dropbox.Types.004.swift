public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsListFileRequestsV2Result: Hashable, Sendable, JSON.Coded {
        public var cursor: String
        public var fileRequests: [Dropbox.FileRequestsFileRequest]
        public var hasMore: Bool

        public init(cursor: String, fileRequests: [Dropbox.FileRequestsFileRequest], hasMore: Bool) {
            self.cursor = cursor
            self.fileRequests = fileRequests
            self.hasMore = hasMore
        }
    }
}

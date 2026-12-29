public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsDeleteFileRequestsResult: Hashable, Sendable, JSON.Coded {
        public var fileRequests: [Dropbox.FileRequestsFileRequest]

        public init(fileRequests: [Dropbox.FileRequestsFileRequest]) {
            self.fileRequests = fileRequests
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsDeleteAllClosedFileRequestsResult: Hashable, Sendable, JSON.Coded {
        public var fileRequests: [Dropbox.FileRequestsFileRequest]

        public init(fileRequests: [Dropbox.FileRequestsFileRequest]) {
            self.fileRequests = fileRequests
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsListFileRequestsResult: Hashable, Sendable, JSON.Coded {
        public var fileRequests: [Dropbox.FileRequestsFileRequest]

        public init(fileRequests: [Dropbox.FileRequestsFileRequest]) {
            self.fileRequests = fileRequests
        }
    }
}

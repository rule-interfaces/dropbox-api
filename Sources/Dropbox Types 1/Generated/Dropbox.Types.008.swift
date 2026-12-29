public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionCursor: Hashable, Sendable, JSON.Coded {
        public var offset: UInt64
        public var sessionId: String

        public init(offset: UInt64, sessionId: String) {
            self.offset = offset
            self.sessionId = sessionId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionStartResult: Hashable, Sendable, JSON.Coded {
        public var sessionId: String

        public init(sessionId: String) {
            self.sessionId = sessionId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesUploadSessionStartBatchResult: Hashable, Sendable, JSON.Coded {
        public var sessionIds: [String]

        public init(sessionIds: [String]) {
            self.sessionIds = sessionIds
        }
    }
}

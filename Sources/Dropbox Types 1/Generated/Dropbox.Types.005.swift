public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilePropertiesUpdateTemplateResult: Hashable, Sendable, JSON.Coded {
        public var templateId: String

        public init(templateId: String) {
            self.templateId = templateId
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsCountFileRequestsResult: Hashable, Sendable, JSON.Coded {
        public var fileRequestCount: UInt64

        public init(fileRequestCount: UInt64) {
            self.fileRequestCount = fileRequestCount
        }
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsListFileRequestsArg: Hashable, Sendable, JSON.Coded {
        public var limit: UInt64?

        public init(limit: UInt64? = nil) {
            self.limit = limit
        }
    }
}

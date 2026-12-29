public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesSearchOptions: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var fileCategories: [Dropbox.FilesFileCategory]?
        public var fileExtensions: [String]?
        public var fileStatus: Dropbox.FilesFileStatus?
        public var filenameOnly: Bool?
        public var maxResults: UInt64?
        public var orderBy: Dropbox.FilesSearchOrderBy?
        public var path: String?

        public init(
            accountId: String? = nil,
            fileCategories: [Dropbox.FilesFileCategory]? = nil,
            fileExtensions: [String]? = nil,
            fileStatus: Dropbox.FilesFileStatus? = nil,
            filenameOnly: Bool? = nil,
            maxResults: UInt64? = nil,
            orderBy: Dropbox.FilesSearchOrderBy? = nil,
            path: String? = nil
        ) {
            self.accountId = accountId
            self.fileCategories = fileCategories
            self.fileExtensions = fileExtensions
            self.fileStatus = fileStatus
            self.filenameOnly = filenameOnly
            self.maxResults = maxResults
            self.orderBy = orderBy
            self.path = path
        }
    }
}

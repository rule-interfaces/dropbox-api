public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFolderLogInfo: Hashable, Sendable, JSON.Coded {
        public var path: Dropbox.TeamLogPathLogInfo
        public var displayName: String?
        public var fileId: String?
        public var fileSize: UInt64?
        public var fileCount: UInt64?

        public init(path: Dropbox.TeamLogPathLogInfo, displayName: String? = nil, fileId: String? = nil, fileSize: UInt64? = nil, fileCount: UInt64? = nil) {
            self.path = path
            self.displayName = displayName
            self.fileId = fileId
            self.fileSize = fileSize
            self.fileCount = fileCount
        }
    }
}

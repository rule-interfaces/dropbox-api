import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAssetLogInfoFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAssetLogInfoFolder.Tag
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
            self.tag = .folder
        }

        private init(tag: Dropbox.TeamLogAssetLogInfoFolder.Tag, path: Dropbox.TeamLogPathLogInfo, displayName: String?, fileId: String?, fileSize: UInt64?, fileCount: UInt64?) {
            self.tag = tag
            self.path = path
            self.displayName = displayName
            self.fileId = fileId
            self.fileSize = fileSize
            self.fileCount = fileCount
        }
    }
}

extension Dropbox.TeamLogAssetLogInfoFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAssetLogInfoFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAssetLogInfoFile: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAssetLogInfoFile.Tag
        public var path: Dropbox.TeamLogPathLogInfo
        public var displayName: String?
        public var fileId: String?
        public var fileSize: UInt64?

        public init(path: Dropbox.TeamLogPathLogInfo, displayName: String? = nil, fileId: String? = nil, fileSize: UInt64? = nil) {
            self.path = path
            self.displayName = displayName
            self.fileId = fileId
            self.fileSize = fileSize
            self.tag = .file
        }

        private init(tag: Dropbox.TeamLogAssetLogInfoFile.Tag, path: Dropbox.TeamLogPathLogInfo, displayName: String?, fileId: String?, fileSize: UInt64?) {
            self.tag = tag
            self.path = path
            self.displayName = displayName
            self.fileId = fileId
            self.fileSize = fileSize
        }
    }
}

extension Dropbox.TeamLogAssetLogInfoFile.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAssetLogInfoFile {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}

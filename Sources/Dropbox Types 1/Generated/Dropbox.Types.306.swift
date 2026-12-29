import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogAssetLogInfoPaperFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogAssetLogInfoPaperFolder.Tag
        public var folderId: String
        public var folderName: String

        public init(folderId: String, folderName: String) {
            self.folderId = folderId
            self.folderName = folderName
            self.tag = .paperFolder
        }

        private init(tag: Dropbox.TeamLogAssetLogInfoPaperFolder.Tag, folderId: String, folderName: String) {
            self.tag = tag
            self.folderId = folderId
            self.folderName = folderName
        }
    }
}

extension Dropbox.TeamLogAssetLogInfoPaperFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogAssetLogInfoPaperFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paperFolder = "paper_folder"
    }
}

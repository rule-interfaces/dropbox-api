import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderGetInfoItemTeamFolderMetadata: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderGetInfoItemTeamFolderMetadata.Tag
        public var contentSyncSettings: [Dropbox.FilesContentSyncSetting]
        public var isTeamSharedDropbox: Bool
        public var name: String
        public var status: Dropbox.TeamTeamFolderStatus
        public var syncSetting: Dropbox.FilesSyncSetting
        public var teamFolderId: String
        public var quotaLimit: Int64?

        public init(
            contentSyncSettings: [Dropbox.FilesContentSyncSetting],
            isTeamSharedDropbox: Bool,
            name: String,
            status: Dropbox.TeamTeamFolderStatus,
            syncSetting: Dropbox.FilesSyncSetting,
            teamFolderId: String,
            quotaLimit: Int64? = nil
        ) {
            self.contentSyncSettings = contentSyncSettings
            self.isTeamSharedDropbox = isTeamSharedDropbox
            self.name = name
            self.status = status
            self.syncSetting = syncSetting
            self.teamFolderId = teamFolderId
            self.quotaLimit = quotaLimit
            self.tag = .teamFolderMetadata
        }

        private init(
            tag: Dropbox.TeamTeamFolderGetInfoItemTeamFolderMetadata.Tag,
            contentSyncSettings: [Dropbox.FilesContentSyncSetting],
            isTeamSharedDropbox: Bool,
            name: String,
            status: Dropbox.TeamTeamFolderStatus,
            syncSetting: Dropbox.FilesSyncSetting,
            teamFolderId: String,
            quotaLimit: Int64?
        ) {
            self.tag = tag
            self.contentSyncSettings = contentSyncSettings
            self.isTeamSharedDropbox = isTeamSharedDropbox
            self.name = name
            self.status = status
            self.syncSetting = syncSetting
            self.teamFolderId = teamFolderId
            self.quotaLimit = quotaLimit
        }
    }
}

extension Dropbox.TeamTeamFolderGetInfoItemTeamFolderMetadata.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderGetInfoItemTeamFolderMetadata {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamFolderMetadata = "team_folder_metadata"
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonFolderIsLimitedTeamFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonFolderIsLimitedTeamFolder.Tag

        public init() {
            self.tag = .folderIsLimitedTeamFolder
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonFolderIsLimitedTeamFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonFolderIsLimitedTeamFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonFolderIsLimitedTeamFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folderIsLimitedTeamFolder = "folder_is_limited_team_folder"
    }
}

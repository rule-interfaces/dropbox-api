import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamFolderAccessErrorInvalidTeamFolderId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamFolderAccessErrorInvalidTeamFolderId.Tag

        public init() {
            self.tag = .invalidTeamFolderId
        }

        private init(tag: Dropbox.TeamTeamFolderAccessErrorInvalidTeamFolderId.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamFolderAccessErrorInvalidTeamFolderId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamFolderAccessErrorInvalidTeamFolderId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invalidTeamFolderId = "invalid_team_folder_id"
    }
}

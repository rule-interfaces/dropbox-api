import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEncryptedFolderRotateTeamKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEncryptedFolderRotateTeamKey.Tag

        public init() {
            self.tag = .encryptedFolderRotateTeamKey
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEncryptedFolderRotateTeamKey.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderRotateTeamKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderRotateTeamKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderRotateTeamKey = "encrypted_folder_rotate_team_key"
    }
}

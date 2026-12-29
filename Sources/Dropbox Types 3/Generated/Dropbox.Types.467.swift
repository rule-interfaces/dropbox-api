import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEncryptedFolderRotateTeamKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEncryptedFolderRotateTeamKey.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .encryptedFolderRotateTeamKey
        }

        private init(tag: Dropbox.TeamLogEventTypeEncryptedFolderRotateTeamKey.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderRotateTeamKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderRotateTeamKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderRotateTeamKey = "encrypted_folder_rotate_team_key"
    }
}

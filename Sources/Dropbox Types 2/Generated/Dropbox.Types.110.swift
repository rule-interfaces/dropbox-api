import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEncryptedFolderInitTeamKeyRotation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamKeyRotation.Tag

        public init() {
            self.tag = .encryptedFolderInitTeamKeyRotation
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamKeyRotation.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamKeyRotation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamKeyRotation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderInitTeamKeyRotation = "encrypted_folder_init_team_key_rotation"
    }
}

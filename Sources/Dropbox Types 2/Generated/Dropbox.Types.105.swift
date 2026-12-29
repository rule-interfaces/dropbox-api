import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEncryptedFolderCancelTeamKeyRotation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEncryptedFolderCancelTeamKeyRotation.Tag

        public init() {
            self.tag = .encryptedFolderCancelTeamKeyRotation
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEncryptedFolderCancelTeamKeyRotation.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderCancelTeamKeyRotation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderCancelTeamKeyRotation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderCancelTeamKeyRotation = "encrypted_folder_cancel_team_key_rotation"
    }
}

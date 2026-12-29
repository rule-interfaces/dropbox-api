import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEncryptedFolderCancelTeamKeyRotation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEncryptedFolderCancelTeamKeyRotation.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .encryptedFolderCancelTeamKeyRotation
        }

        private init(tag: Dropbox.TeamLogEventTypeEncryptedFolderCancelTeamKeyRotation.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderCancelTeamKeyRotation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderCancelTeamKeyRotation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderCancelTeamKeyRotation = "encrypted_folder_cancel_team_key_rotation"
    }
}

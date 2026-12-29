import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEncryptedFolderInitTeamKeyRotation: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEncryptedFolderInitTeamKeyRotation.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .encryptedFolderInitTeamKeyRotation
        }

        private init(tag: Dropbox.TeamLogEventTypeEncryptedFolderInitTeamKeyRotation.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderInitTeamKeyRotation.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderInitTeamKeyRotation {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderInitTeamKeyRotation = "encrypted_folder_init_team_key_rotation"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEncryptedFolderInitTeamKeyRotationDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamKeyRotationDetails.Tag
        public var teamKeyId: String

        public init(teamKeyId: String) {
            self.teamKeyId = teamKeyId
            self.tag = .encryptedFolderInitTeamKeyRotationDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamKeyRotationDetails.Tag, teamKeyId: String) {
            self.tag = tag
            self.teamKeyId = teamKeyId
        }
    }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamKeyRotationDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamKeyRotationDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderInitTeamKeyRotationDetails = "encrypted_folder_init_team_key_rotation_details"
    }
}

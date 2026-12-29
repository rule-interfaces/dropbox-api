import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEncryptedFolderCancelTeamKeyRotationDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEncryptedFolderCancelTeamKeyRotationDetails.Tag
        public var teamKeyId: String

        public init(teamKeyId: String) {
            self.teamKeyId = teamKeyId
            self.tag = .encryptedFolderCancelTeamKeyRotationDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEncryptedFolderCancelTeamKeyRotationDetails.Tag, teamKeyId: String) {
            self.tag = tag
            self.teamKeyId = teamKeyId
        }
    }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderCancelTeamKeyRotationDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderCancelTeamKeyRotationDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderCancelTeamKeyRotationDetails = "encrypted_folder_cancel_team_key_rotation_details"
    }
}

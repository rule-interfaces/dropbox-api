import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEncryptedFolderRotateTeamKeyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEncryptedFolderRotateTeamKeyDetails.Tag
        public var teamKeyId: String

        public init(teamKeyId: String) {
            self.teamKeyId = teamKeyId
            self.tag = .encryptedFolderRotateTeamKeyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEncryptedFolderRotateTeamKeyDetails.Tag, teamKeyId: String) {
            self.tag = tag
            self.teamKeyId = teamKeyId
        }
    }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderRotateTeamKeyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderRotateTeamKeyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderRotateTeamKeyDetails = "encrypted_folder_rotate_team_key_details"
    }
}

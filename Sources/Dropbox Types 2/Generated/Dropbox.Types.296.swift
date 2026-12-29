import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEncryptedFolderEnrollTeamDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEncryptedFolderEnrollTeamDetails.Tag

        public init() {
            self.tag = .encryptedFolderEnrollTeamDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEncryptedFolderEnrollTeamDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderEnrollTeamDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderEnrollTeamDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderEnrollTeamDetails = "encrypted_folder_enroll_team_details"
    }
}

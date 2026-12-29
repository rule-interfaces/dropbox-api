import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEncryptedFolderInitTeamUnenrollmentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamUnenrollmentDetails.Tag

        public init() {
            self.tag = .encryptedFolderInitTeamUnenrollmentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamUnenrollmentDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamUnenrollmentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderInitTeamUnenrollmentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderInitTeamUnenrollmentDetails = "encrypted_folder_init_team_unenrollment_details"
    }
}

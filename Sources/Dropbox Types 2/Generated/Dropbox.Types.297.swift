import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsEncryptedFolderFinishTeamUnenrollmentDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsEncryptedFolderFinishTeamUnenrollmentDetails.Tag

        public init() {
            self.tag = .encryptedFolderFinishTeamUnenrollmentDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsEncryptedFolderFinishTeamUnenrollmentDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderFinishTeamUnenrollmentDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsEncryptedFolderFinishTeamUnenrollmentDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderFinishTeamUnenrollmentDetails = "encrypted_folder_finish_team_unenrollment_details"
    }
}

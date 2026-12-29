import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEncryptedFolderFinishTeamUnenrollment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEncryptedFolderFinishTeamUnenrollment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .encryptedFolderFinishTeamUnenrollment
        }

        private init(tag: Dropbox.TeamLogEventTypeEncryptedFolderFinishTeamUnenrollment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderFinishTeamUnenrollment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderFinishTeamUnenrollment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderFinishTeamUnenrollment = "encrypted_folder_finish_team_unenrollment"
    }
}

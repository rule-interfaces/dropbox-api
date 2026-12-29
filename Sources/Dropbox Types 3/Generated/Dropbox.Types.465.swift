import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeEncryptedFolderInitTeamUnenrollment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeEncryptedFolderInitTeamUnenrollment.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .encryptedFolderInitTeamUnenrollment
        }

        private init(tag: Dropbox.TeamLogEventTypeEncryptedFolderInitTeamUnenrollment.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderInitTeamUnenrollment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeEncryptedFolderInitTeamUnenrollment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderInitTeamUnenrollment = "encrypted_folder_init_team_unenrollment"
    }
}

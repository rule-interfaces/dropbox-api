import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEncryptedFolderFinishTeamUnenrollment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEncryptedFolderFinishTeamUnenrollment.Tag

        public init() {
            self.tag = .encryptedFolderFinishTeamUnenrollment
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEncryptedFolderFinishTeamUnenrollment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderFinishTeamUnenrollment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderFinishTeamUnenrollment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderFinishTeamUnenrollment = "encrypted_folder_finish_team_unenrollment"
    }
}

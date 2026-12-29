import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEncryptedFolderInitTeamUnenrollment: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamUnenrollment.Tag

        public init() {
            self.tag = .encryptedFolderInitTeamUnenrollment
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamUnenrollment.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamUnenrollment.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderInitTeamUnenrollment {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderInitTeamUnenrollment = "encrypted_folder_init_team_unenrollment"
    }
}

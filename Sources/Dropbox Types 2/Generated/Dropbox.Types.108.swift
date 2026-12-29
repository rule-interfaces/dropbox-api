import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgEncryptedFolderEnrollTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollTeam.Tag

        public init() {
            self.tag = .encryptedFolderEnrollTeam
        }

        private init(tag: Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgEncryptedFolderEnrollTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedFolderEnrollTeam = "encrypted_folder_enroll_team"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamEncryptionKeyCancelKeyDeletion: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCancelKeyDeletion.Tag

        public init() {
            self.tag = .teamEncryptionKeyCancelKeyDeletion
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCancelKeyDeletion.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCancelKeyDeletion.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyCancelKeyDeletion {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyCancelKeyDeletion = "team_encryption_key_cancel_key_deletion"
    }
}

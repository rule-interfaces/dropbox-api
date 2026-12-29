import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamEncryptionKeyDeactivateKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDeactivateKey.Tag

        public init() {
            self.tag = .teamEncryptionKeyDeactivateKey
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDeactivateKey.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDeactivateKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDeactivateKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyDeactivateKey = "team_encryption_key_deactivate_key"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTeamEncryptionKeyDisableKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDisableKey.Tag

        public init() {
            self.tag = .teamEncryptionKeyDisableKey
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDisableKey.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDisableKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTeamEncryptionKeyDisableKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamEncryptionKeyDisableKey = "team_encryption_key_disable_key"
    }
}

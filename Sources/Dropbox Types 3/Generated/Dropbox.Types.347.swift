import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTfaRemoveSecurityKey: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTfaRemoveSecurityKey.Tag

        public init() {
            self.tag = .tfaRemoveSecurityKey
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTfaRemoveSecurityKey.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTfaRemoveSecurityKey.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTfaRemoveSecurityKey {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaRemoveSecurityKey = "tfa_remove_security_key"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTfaReset: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTfaReset.Tag

        public init() {
            self.tag = .tfaReset
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTfaReset.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTfaReset.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTfaReset {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaReset = "tfa_reset"
    }
}

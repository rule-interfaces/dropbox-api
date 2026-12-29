import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTfaAddException: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTfaAddException.Tag

        public init() {
            self.tag = .tfaAddException
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTfaAddException.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTfaAddException.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTfaAddException {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaAddException = "tfa_add_exception"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgTfaChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgTfaChangePolicy.Tag

        public init() {
            self.tag = .tfaChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgTfaChangePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgTfaChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgTfaChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tfaChangePolicy = "tfa_change_policy"
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogChangeLinkExpirationPolicyAllowed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogChangeLinkExpirationPolicyAllowed.Tag

        public init() {
            self.tag = .allowed
        }

        private init(tag: Dropbox.TeamLogChangeLinkExpirationPolicyAllowed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogChangeLinkExpirationPolicyAllowed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogChangeLinkExpirationPolicyAllowed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowed
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogChangeLinkExpirationPolicyNotAllowed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogChangeLinkExpirationPolicyNotAllowed.Tag

        public init() {
            self.tag = .notAllowed
        }

        private init(tag: Dropbox.TeamLogChangeLinkExpirationPolicyNotAllowed.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogChangeLinkExpirationPolicyNotAllowed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogChangeLinkExpirationPolicyNotAllowed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case notAllowed = "not_allowed"
    }
}

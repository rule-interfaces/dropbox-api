import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEnforceLinkPasswordPolicyRequired: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEnforceLinkPasswordPolicyRequired.Tag

        public init() {
            self.tag = .required
        }

        private init(tag: Dropbox.TeamLogEnforceLinkPasswordPolicyRequired.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEnforceLinkPasswordPolicyRequired.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEnforceLinkPasswordPolicyRequired {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case required
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDefaultLinkExpirationDaysPolicyDay1: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay1.Tag

        public init() {
            self.tag = .day1
        }

        private init(tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay1.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay1.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay1 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day1 = "day_1"
    }
}

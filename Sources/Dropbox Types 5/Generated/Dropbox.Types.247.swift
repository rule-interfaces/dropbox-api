import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesDefaultLinkExpirationDaysPolicyDay180: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay180.Tag

        public init() {
            self.tag = .day180
        }

        private init(tag: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay180.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay180.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay180 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day180 = "day_180"
    }
}

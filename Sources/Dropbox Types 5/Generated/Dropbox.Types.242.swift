import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesDefaultLinkExpirationDaysPolicyDay1: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay1.Tag

        public init() {
            self.tag = .day1
        }

        private init(tag: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay1.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay1.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay1 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day1 = "day_1"
    }
}

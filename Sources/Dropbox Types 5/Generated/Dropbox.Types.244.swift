import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesDefaultLinkExpirationDaysPolicyDay7: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay7.Tag

        public init() {
            self.tag = .day7
        }

        private init(tag: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay7.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay7.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay7 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day7 = "day_7"
    }
}

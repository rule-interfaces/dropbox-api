import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesDefaultLinkExpirationDaysPolicyDay90: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay90.Tag

        public init() {
            self.tag = .day90
        }

        private init(tag: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay90.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay90.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyDay90 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day90 = "day_90"
    }
}

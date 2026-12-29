import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesDefaultLinkExpirationDaysPolicyYear1: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyYear1.Tag

        public init() {
            self.tag = .year1
        }

        private init(tag: Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyYear1.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyYear1.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesDefaultLinkExpirationDaysPolicyYear1 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case year1 = "year_1"
    }
}

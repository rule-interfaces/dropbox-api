import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDefaultLinkExpirationDaysPolicyDay3: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay3.Tag

        public init() {
            self.tag = .day3
        }

        private init(tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay3.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay3.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay3 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day3 = "day_3"
    }
}

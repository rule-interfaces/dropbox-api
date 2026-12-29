import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDefaultLinkExpirationDaysPolicyDay30: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay30.Tag

        public init() {
            self.tag = .day30
        }

        private init(tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay30.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay30.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay30 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day30 = "day_30"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDefaultLinkExpirationDaysPolicyDay7: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay7.Tag

        public init() {
            self.tag = .day7
        }

        private init(tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay7.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay7.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay7 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day7 = "day_7"
    }
}

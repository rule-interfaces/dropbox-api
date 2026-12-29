import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDefaultLinkExpirationDaysPolicyNone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyNone.Tag

        public init() {
            self.tag = .none
        }

        private init(tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyNone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyNone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyNone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDefaultLinkExpirationDaysPolicyYear1: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyYear1.Tag

        public init() {
            self.tag = .year1
        }

        private init(tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyYear1.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyYear1.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyYear1 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case year1 = "year_1"
    }
}

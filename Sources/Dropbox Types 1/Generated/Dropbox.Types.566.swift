import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDefaultLinkExpirationDaysPolicyDay90: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay90.Tag

        public init() {
            self.tag = .day90
        }

        private init(tag: Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay90.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay90.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDefaultLinkExpirationDaysPolicyDay90 {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case day90 = "day_90"
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperAddPaperDocUserResultDailyLimitReached: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperAddPaperDocUserResultDailyLimitReached.Tag

        public init() {
            self.tag = .dailyLimitReached
        }

        private init(tag: Dropbox.PaperAddPaperDocUserResultDailyLimitReached.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperAddPaperDocUserResultDailyLimitReached.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperAddPaperDocUserResultDailyLimitReached {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dailyLimitReached = "daily_limit_reached"
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsGracePeriodSevenDays: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FileRequestsGracePeriodSevenDays.Tag

        public init() {
            self.tag = .sevenDays
        }

        private init(tag: Dropbox.FileRequestsGracePeriodSevenDays.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FileRequestsGracePeriodSevenDays.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FileRequestsGracePeriodSevenDays {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sevenDays = "seven_days"
    }
}

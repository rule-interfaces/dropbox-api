import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileRequestsGracePeriodTwoDays: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.FileRequestsGracePeriodTwoDays.Tag

        public init() {
            self.tag = .twoDays
        }

        private init(tag: Dropbox.FileRequestsGracePeriodTwoDays.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.FileRequestsGracePeriodTwoDays.Tag {
    public var description: String { rawValue }
}

extension Dropbox.FileRequestsGracePeriodTwoDays {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twoDays = "two_days"
    }
}

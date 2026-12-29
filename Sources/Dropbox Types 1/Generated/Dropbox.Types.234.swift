import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventCategoryFileRequests: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventCategoryFileRequests.Tag

        public init() {
            self.tag = .fileRequests
        }

        private init(tag: Dropbox.TeamLogEventCategoryFileRequests.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventCategoryFileRequests.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventCategoryFileRequests {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileRequests = "file_requests"
    }
}

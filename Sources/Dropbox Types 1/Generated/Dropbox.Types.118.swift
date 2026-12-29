import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncCommonPollEmptyResultInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.AsyncCommonPollEmptyResultInProgress.Tag

        public init() {
            self.tag = .inProgress
        }

        private init(tag: Dropbox.AsyncCommonPollEmptyResultInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.AsyncCommonPollEmptyResultInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.AsyncCommonPollEmptyResultInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
    }
}

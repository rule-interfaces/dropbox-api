import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncCommonPollEmptyResultComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.AsyncCommonPollEmptyResultComplete.Tag

        public init() {
            self.tag = .complete
        }

        private init(tag: Dropbox.AsyncCommonPollEmptyResultComplete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.AsyncCommonPollEmptyResultComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.AsyncCommonPollEmptyResultComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AsyncCommonLaunchEmptyResultComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.AsyncCommonLaunchEmptyResultComplete.Tag

        public init() {
            self.tag = .complete
        }

        private init(tag: Dropbox.AsyncCommonLaunchEmptyResultComplete.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.AsyncCommonLaunchEmptyResultComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.AsyncCommonLaunchEmptyResultComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogContextLogInfoAnonymous: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogContextLogInfoAnonymous.Tag

        public init() {
            self.tag = .anonymous
        }

        private init(tag: Dropbox.TeamLogContextLogInfoAnonymous.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogContextLogInfoAnonymous.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogContextLogInfoAnonymous {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anonymous
    }
}

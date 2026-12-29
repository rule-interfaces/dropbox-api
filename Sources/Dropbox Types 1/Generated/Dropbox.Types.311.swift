import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogContextLogInfoTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogContextLogInfoTeam.Tag

        public init() {
            self.tag = .team
        }

        private init(tag: Dropbox.TeamLogContextLogInfoTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogContextLogInfoTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogContextLogInfoTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}

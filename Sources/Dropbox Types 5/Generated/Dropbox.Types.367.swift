import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTrustedTeamsRequestStateLinked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTrustedTeamsRequestStateLinked.Tag

        public init() {
            self.tag = .linked
        }

        private init(tag: Dropbox.TeamLogTrustedTeamsRequestStateLinked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTrustedTeamsRequestStateLinked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTrustedTeamsRequestStateLinked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case linked
    }
}

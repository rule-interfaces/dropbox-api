import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFedHandshakeActionRemovedTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFedHandshakeActionRemovedTeam.Tag

        public init() {
            self.tag = .removedTeam
        }

        private init(tag: Dropbox.TeamLogFedHandshakeActionRemovedTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFedHandshakeActionRemovedTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFedHandshakeActionRemovedTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case removedTeam = "removed_team"
    }
}

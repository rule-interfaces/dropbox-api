import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFedExtraDetailsTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFedExtraDetailsTeam.Tag
        public var team: String

        public init(team: String) {
            self.team = team
            self.tag = .team
        }

        private init(tag: Dropbox.TeamLogFedExtraDetailsTeam.Tag, team: String) {
            self.tag = tag
            self.team = team
        }
    }
}

extension Dropbox.TeamLogFedExtraDetailsTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFedExtraDetailsTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTrustedTeamsRequestActionAccepted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTrustedTeamsRequestActionAccepted.Tag

        public init() {
            self.tag = .accepted
        }

        private init(tag: Dropbox.TeamLogTrustedTeamsRequestActionAccepted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTrustedTeamsRequestActionAccepted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTrustedTeamsRequestActionAccepted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accepted
    }
}

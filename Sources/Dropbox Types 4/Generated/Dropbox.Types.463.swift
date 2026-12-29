import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogReplayLinkAccessTeamAndApproved: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogReplayLinkAccessTeamAndApproved.Tag

        public init() {
            self.tag = .teamAndApproved
        }

        private init(tag: Dropbox.TeamLogReplayLinkAccessTeamAndApproved.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogReplayLinkAccessTeamAndApproved.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogReplayLinkAccessTeamAndApproved {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamAndApproved = "team_and_approved"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogReplayLinkAccessTeamOnly: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogReplayLinkAccessTeamOnly.Tag

        public init() {
            self.tag = .teamOnly
        }

        private init(tag: Dropbox.TeamLogReplayLinkAccessTeamOnly.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogReplayLinkAccessTeamOnly.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogReplayLinkAccessTeamOnly {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamOnly = "team_only"
    }
}

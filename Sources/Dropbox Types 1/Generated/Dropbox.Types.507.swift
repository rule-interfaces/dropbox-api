import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashStackSharingScopeTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashStackSharingScopeTeam.Tag

        public init() {
            self.tag = .team
        }

        private init(tag: Dropbox.TeamLogDashStackSharingScopeTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashStackSharingScopeTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashStackSharingScopeTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogDashStackSharingScopeUnknown: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogDashStackSharingScopeUnknown.Tag

        public init() {
            self.tag = .unknown
        }

        private init(tag: Dropbox.TeamLogDashStackSharingScopeUnknown.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogDashStackSharingScopeUnknown.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogDashStackSharingScopeUnknown {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}

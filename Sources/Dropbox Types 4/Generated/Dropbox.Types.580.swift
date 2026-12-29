import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTrustedTeamsRequestActionDeclined: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTrustedTeamsRequestActionDeclined.Tag

        public init() {
            self.tag = .declined
        }

        private init(tag: Dropbox.TeamLogTrustedTeamsRequestActionDeclined.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTrustedTeamsRequestActionDeclined.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTrustedTeamsRequestActionDeclined {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case declined
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTrustedTeamsRequestActionExpired: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTrustedTeamsRequestActionExpired.Tag

        public init() {
            self.tag = .expired
        }

        private init(tag: Dropbox.TeamLogTrustedTeamsRequestActionExpired.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTrustedTeamsRequestActionExpired.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTrustedTeamsRequestActionExpired {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case expired
    }
}

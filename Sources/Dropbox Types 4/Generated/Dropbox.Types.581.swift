import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTrustedTeamsRequestActionInvited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTrustedTeamsRequestActionInvited.Tag

        public init() {
            self.tag = .invited
        }

        private init(tag: Dropbox.TeamLogTrustedTeamsRequestActionInvited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTrustedTeamsRequestActionInvited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTrustedTeamsRequestActionInvited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invited
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTrustedTeamsRequestActionRevoked: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTrustedTeamsRequestActionRevoked.Tag

        public init() {
            self.tag = .revoked
        }

        private init(tag: Dropbox.TeamLogTrustedTeamsRequestActionRevoked.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTrustedTeamsRequestActionRevoked.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTrustedTeamsRequestActionRevoked {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case revoked
    }
}

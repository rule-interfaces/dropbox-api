import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFedHandshakeActionInviteExpired: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFedHandshakeActionInviteExpired.Tag

        public init() {
            self.tag = .inviteExpired
        }

        private init(tag: Dropbox.TeamLogFedHandshakeActionInviteExpired.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFedHandshakeActionInviteExpired.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFedHandshakeActionInviteExpired {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inviteExpired = "invite_expired"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFedHandshakeActionInvited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFedHandshakeActionInvited.Tag

        public init() {
            self.tag = .invited
        }

        private init(tag: Dropbox.TeamLogFedHandshakeActionInvited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFedHandshakeActionInvited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFedHandshakeActionInvited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invited
    }
}

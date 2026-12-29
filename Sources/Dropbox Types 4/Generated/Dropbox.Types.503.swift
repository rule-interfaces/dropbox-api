import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberSendInvitePolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberSendInvitePolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.TeamLogMemberSendInvitePolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberSendInvitePolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberSendInvitePolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberSendInvitePolicyEveryone: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberSendInvitePolicyEveryone.Tag

        public init() {
            self.tag = .everyone
        }

        private init(tag: Dropbox.TeamLogMemberSendInvitePolicyEveryone.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberSendInvitePolicyEveryone.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberSendInvitePolicyEveryone {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case everyone
    }
}

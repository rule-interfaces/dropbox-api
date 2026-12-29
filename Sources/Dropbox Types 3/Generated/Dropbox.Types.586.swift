import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberRequestsChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberRequestsChangePolicy.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberRequestsChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberRequestsChangePolicy.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberRequestsChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberRequestsChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberRequestsChangePolicy = "member_requests_change_policy"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberSendInvitePolicyChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberSendInvitePolicyChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberSendInvitePolicyChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberSendInvitePolicyChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberSendInvitePolicyChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberSendInvitePolicyChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSendInvitePolicyChanged = "member_send_invite_policy_changed"
    }
}

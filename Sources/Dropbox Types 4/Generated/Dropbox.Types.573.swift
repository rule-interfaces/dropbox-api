import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFedHandshakeActionRejectedInvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFedHandshakeActionRejectedInvite.Tag

        public init() {
            self.tag = .rejectedInvite
        }

        private init(tag: Dropbox.TeamLogFedHandshakeActionRejectedInvite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFedHandshakeActionRejectedInvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFedHandshakeActionRejectedInvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rejectedInvite = "rejected_invite"
    }
}

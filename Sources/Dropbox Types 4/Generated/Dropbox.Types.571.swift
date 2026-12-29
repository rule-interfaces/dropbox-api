import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFedHandshakeActionCanceledInvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFedHandshakeActionCanceledInvite.Tag

        public init() {
            self.tag = .canceledInvite
        }

        private init(tag: Dropbox.TeamLogFedHandshakeActionCanceledInvite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFedHandshakeActionCanceledInvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFedHandshakeActionCanceledInvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case canceledInvite = "canceled_invite"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFedHandshakeActionAcceptedInvite: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFedHandshakeActionAcceptedInvite.Tag

        public init() {
            self.tag = .acceptedInvite
        }

        private init(tag: Dropbox.TeamLogFedHandshakeActionAcceptedInvite.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogFedHandshakeActionAcceptedInvite.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFedHandshakeActionAcceptedInvite {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case acceptedInvite = "accepted_invite"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogTrustedTeamsRequestStateInvited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogTrustedTeamsRequestStateInvited.Tag

        public init() {
            self.tag = .invited
        }

        private init(tag: Dropbox.TeamLogTrustedTeamsRequestStateInvited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogTrustedTeamsRequestStateInvited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogTrustedTeamsRequestStateInvited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invited
    }
}

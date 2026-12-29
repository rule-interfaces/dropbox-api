import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamMemberStatusInvited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamMemberStatusInvited.Tag

        public init() {
            self.tag = .invited
        }

        private init(tag: Dropbox.TeamTeamMemberStatusInvited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamMemberStatusInvited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamMemberStatusInvited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invited
    }
}

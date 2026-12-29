import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamMembershipTypeLimited: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamMembershipTypeLimited.Tag

        public init() {
            self.tag = .limited
        }

        private init(tag: Dropbox.TeamTeamMembershipTypeLimited.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamMembershipTypeLimited.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamMembershipTypeLimited {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case limited
    }
}

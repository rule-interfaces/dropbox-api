import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamTeamMemberStatusSuspended: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamTeamMemberStatusSuspended.Tag

        public init() {
            self.tag = .suspended
        }

        private init(tag: Dropbox.TeamTeamMemberStatusSuspended.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamTeamMemberStatusSuspended.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamTeamMemberStatusSuspended {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case suspended
    }
}

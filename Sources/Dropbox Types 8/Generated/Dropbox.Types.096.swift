import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersAddJobStatusComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMembersAddJobStatusComplete.Tag
        public var complete: [Dropbox.TeamMemberAddResult]

        public init(complete: [Dropbox.TeamMemberAddResult]) {
            self.complete = complete
            self.tag = .complete
        }

        private init(tag: Dropbox.TeamMembersAddJobStatusComplete.Tag, complete: [Dropbox.TeamMemberAddResult]) {
            self.tag = tag
            self.complete = complete
        }
    }
}

extension Dropbox.TeamMembersAddJobStatusComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMembersAddJobStatusComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}

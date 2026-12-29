import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersAddJobStatusV2ResultComplete: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMembersAddJobStatusV2ResultComplete.Tag
        public var complete: [Dropbox.TeamMemberAddV2Result]

        public init(complete: [Dropbox.TeamMemberAddV2Result]) {
            self.complete = complete
            self.tag = .complete
        }

        private init(tag: Dropbox.TeamMembersAddJobStatusV2ResultComplete.Tag, complete: [Dropbox.TeamMemberAddV2Result]) {
            self.tag = tag
            self.complete = complete
        }
    }
}

extension Dropbox.TeamMembersAddJobStatusV2ResultComplete.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMembersAddJobStatusV2ResultComplete {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case complete
    }
}

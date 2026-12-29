import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersAddJobStatusV2ResultInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMembersAddJobStatusV2ResultInProgress.Tag

        public init() {
            self.tag = .inProgress
        }

        private init(tag: Dropbox.TeamMembersAddJobStatusV2ResultInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamMembersAddJobStatusV2ResultInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMembersAddJobStatusV2ResultInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
    }
}

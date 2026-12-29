import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembersPageMembersSuspendBatchJobStatusInProgress: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.MembersPageMembersSuspendBatchJobStatusInProgress.Tag

        public init() {
            self.tag = .inProgress
        }

        private init(tag: Dropbox.MembersPageMembersSuspendBatchJobStatusInProgress.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.MembersPageMembersSuspendBatchJobStatusInProgress.Tag {
    public var description: String { rawValue }
}

extension Dropbox.MembersPageMembersSuspendBatchJobStatusInProgress {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inProgress = "in_progress"
    }
}

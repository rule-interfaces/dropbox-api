import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembersPageMembersSuspendBatchJobStatusFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.MembersPageMembersSuspendBatchJobStatusFailed.Tag
        public var failed: Dropbox.MembersPageMembersSuspendBatchTaskFailure

        public init(failed: Dropbox.MembersPageMembersSuspendBatchTaskFailure) {
            self.failed = failed
            self.tag = .failed
        }

        private init(tag: Dropbox.MembersPageMembersSuspendBatchJobStatusFailed.Tag, failed: Dropbox.MembersPageMembersSuspendBatchTaskFailure) {
            self.tag = tag
            self.failed = failed
        }
    }
}

extension Dropbox.MembersPageMembersSuspendBatchJobStatusFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.MembersPageMembersSuspendBatchJobStatusFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

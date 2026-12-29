import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MembersPageMembersSuspendBatchTaskFailureUnusableResult: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.MembersPageMembersSuspendBatchTaskFailureUnusableResult.Tag

        public init() {
            self.tag = .unusableResult
        }

        private init(tag: Dropbox.MembersPageMembersSuspendBatchTaskFailureUnusableResult.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.MembersPageMembersSuspendBatchTaskFailureUnusableResult.Tag {
    public var description: String { rawValue }
}

extension Dropbox.MembersPageMembersSuspendBatchTaskFailureUnusableResult {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unusableResult = "unusable_result"
    }
}

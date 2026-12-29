import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamMembersAddJobStatusV2ResultFailed: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamMembersAddJobStatusV2ResultFailed.Tag
        public var failed: String?

        public init(failed: String? = nil) {
            self.failed = failed
            self.tag = .failed
        }

        private init(tag: Dropbox.TeamMembersAddJobStatusV2ResultFailed.Tag, failed: String?) {
            self.tag = tag
            self.failed = failed
        }
    }
}

extension Dropbox.TeamMembersAddJobStatusV2ResultFailed.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamMembersAddJobStatusV2ResultFailed {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

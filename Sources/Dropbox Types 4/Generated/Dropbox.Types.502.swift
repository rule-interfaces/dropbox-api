import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogMemberRequestsPolicyRequireApproval: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogMemberRequestsPolicyRequireApproval.Tag

        public init() {
            self.tag = .requireApproval
        }

        private init(tag: Dropbox.TeamLogMemberRequestsPolicyRequireApproval.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogMemberRequestsPolicyRequireApproval.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogMemberRequestsPolicyRequireApproval {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requireApproval = "require_approval"
    }
}

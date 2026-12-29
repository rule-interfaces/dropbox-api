import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharingMemberPolicyForbidWithExclusions: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharingMemberPolicyForbidWithExclusions.Tag

        public init() {
            self.tag = .forbidWithExclusions
        }

        private init(tag: Dropbox.TeamLogSharingMemberPolicyForbidWithExclusions.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharingMemberPolicyForbidWithExclusions.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharingMemberPolicyForbidWithExclusions {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case forbidWithExclusions = "forbid_with_exclusions"
    }
}

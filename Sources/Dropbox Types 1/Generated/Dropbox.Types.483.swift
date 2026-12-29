import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingVisibilityPolicyDisallowedReasonUserNotOnTeam: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingVisibilityPolicyDisallowedReasonUserNotOnTeam.Tag

        public init() {
            self.tag = .userNotOnTeam
        }

        private init(tag: Dropbox.SharingVisibilityPolicyDisallowedReasonUserNotOnTeam.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingVisibilityPolicyDisallowedReasonUserNotOnTeam.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingVisibilityPolicyDisallowedReasonUserNotOnTeam {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userNotOnTeam = "user_not_on_team"
    }
}

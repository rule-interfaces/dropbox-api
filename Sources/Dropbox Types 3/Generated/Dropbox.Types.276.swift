import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberSpaceLimitsChangeCapsTypePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCapsTypePolicy.Tag

        public init() {
            self.tag = .memberSpaceLimitsChangeCapsTypePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCapsTypePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCapsTypePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCapsTypePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsChangeCapsTypePolicy = "member_space_limits_change_caps_type_policy"
    }
}

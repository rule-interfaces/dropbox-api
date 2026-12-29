import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberSpaceLimitsChangePolicy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangePolicy.Tag

        public init() {
            self.tag = .memberSpaceLimitsChangePolicy
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangePolicy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangePolicy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangePolicy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsChangePolicy = "member_space_limits_change_policy"
    }
}

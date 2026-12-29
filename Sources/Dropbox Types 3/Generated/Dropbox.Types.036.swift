import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberSpaceLimitsChangeCustomQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCustomQuota.Tag

        public init() {
            self.tag = .memberSpaceLimitsChangeCustomQuota
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCustomQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCustomQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsChangeCustomQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsChangeCustomQuota = "member_space_limits_change_custom_quota"
    }
}

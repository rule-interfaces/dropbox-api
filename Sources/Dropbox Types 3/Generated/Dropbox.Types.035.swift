import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberSpaceLimitsAddCustomQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsAddCustomQuota.Tag

        public init() {
            self.tag = .memberSpaceLimitsAddCustomQuota
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsAddCustomQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsAddCustomQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsAddCustomQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsAddCustomQuota = "member_space_limits_add_custom_quota"
    }
}

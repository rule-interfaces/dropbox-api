import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgMemberSpaceLimitsRemoveCustomQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsRemoveCustomQuota.Tag

        public init() {
            self.tag = .memberSpaceLimitsRemoveCustomQuota
        }

        private init(tag: Dropbox.TeamLogEventTypeArgMemberSpaceLimitsRemoveCustomQuota.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsRemoveCustomQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgMemberSpaceLimitsRemoveCustomQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsRemoveCustomQuota = "member_space_limits_remove_custom_quota"
    }
}

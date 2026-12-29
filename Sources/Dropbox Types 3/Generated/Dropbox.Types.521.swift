import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberSpaceLimitsRemoveCustomQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberSpaceLimitsRemoveCustomQuota.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberSpaceLimitsRemoveCustomQuota
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberSpaceLimitsRemoveCustomQuota.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberSpaceLimitsRemoveCustomQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberSpaceLimitsRemoveCustomQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsRemoveCustomQuota = "member_space_limits_remove_custom_quota"
    }
}

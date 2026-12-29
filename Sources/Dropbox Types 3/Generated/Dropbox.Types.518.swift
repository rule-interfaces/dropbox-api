import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeMemberSpaceLimitsAddCustomQuota: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeMemberSpaceLimitsAddCustomQuota.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .memberSpaceLimitsAddCustomQuota
        }

        private init(tag: Dropbox.TeamLogEventTypeMemberSpaceLimitsAddCustomQuota.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeMemberSpaceLimitsAddCustomQuota.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeMemberSpaceLimitsAddCustomQuota {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsAddCustomQuota = "member_space_limits_add_custom_quota"
    }
}

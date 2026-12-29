import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSpaceLimitsAddCustomQuotaDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddCustomQuotaDetails.Tag
        public var newValue: UInt64

        public init(newValue: UInt64) {
            self.newValue = newValue
            self.tag = .memberSpaceLimitsAddCustomQuotaDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddCustomQuotaDetails.Tag, newValue: UInt64) {
            self.tag = tag
            self.newValue = newValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddCustomQuotaDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsAddCustomQuotaDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsAddCustomQuotaDetails = "member_space_limits_add_custom_quota_details"
    }
}

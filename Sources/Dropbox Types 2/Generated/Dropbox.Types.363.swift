import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSpaceLimitsChangeCustomQuotaDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCustomQuotaDetails.Tag
        public var newValue: UInt64
        public var previousValue: UInt64

        public init(newValue: UInt64, previousValue: UInt64) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .memberSpaceLimitsChangeCustomQuotaDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCustomQuotaDetails.Tag, newValue: UInt64, previousValue: UInt64) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCustomQuotaDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCustomQuotaDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsChangeCustomQuotaDetails = "member_space_limits_change_custom_quota_details"
    }
}

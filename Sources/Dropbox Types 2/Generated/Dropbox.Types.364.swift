import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSpaceLimitsRemoveCustomQuotaDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveCustomQuotaDetails.Tag

        public init() {
            self.tag = .memberSpaceLimitsRemoveCustomQuotaDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveCustomQuotaDetails.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveCustomQuotaDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsRemoveCustomQuotaDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsRemoveCustomQuotaDetails = "member_space_limits_remove_custom_quota_details"
    }
}

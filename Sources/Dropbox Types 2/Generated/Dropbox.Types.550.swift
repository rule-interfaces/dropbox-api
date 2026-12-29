import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSpaceLimitsChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangePolicyDetails.Tag
        public var newValue: UInt64?
        public var previousValue: UInt64?

        public init(newValue: UInt64? = nil, previousValue: UInt64? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .memberSpaceLimitsChangePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangePolicyDetails.Tag, newValue: UInt64?, previousValue: UInt64?) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsChangePolicyDetails = "member_space_limits_change_policy_details"
    }
}

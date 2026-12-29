import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberSpaceLimitsChangeCapsTypePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCapsTypePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogSpaceCapsType
        public var previousValue: Dropbox.TeamLogSpaceCapsType

        public init(newValue: Dropbox.TeamLogSpaceCapsType, previousValue: Dropbox.TeamLogSpaceCapsType) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .memberSpaceLimitsChangeCapsTypePolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCapsTypePolicyDetails.Tag, newValue: Dropbox.TeamLogSpaceCapsType, previousValue: Dropbox.TeamLogSpaceCapsType) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCapsTypePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberSpaceLimitsChangeCapsTypePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberSpaceLimitsChangeCapsTypePolicyDetails = "member_space_limits_change_caps_type_policy_details"
    }
}

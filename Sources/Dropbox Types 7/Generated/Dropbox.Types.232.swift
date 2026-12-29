import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsClassificationChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsClassificationChangePolicyDetails.Tag
        public var classificationType: Dropbox.TeamLogClassificationType
        public var newValue: Dropbox.TeamLogClassificationPolicyEnumWrapper
        public var previousValue: Dropbox.TeamLogClassificationPolicyEnumWrapper

        public init(classificationType: Dropbox.TeamLogClassificationType, newValue: Dropbox.TeamLogClassificationPolicyEnumWrapper, previousValue: Dropbox.TeamLogClassificationPolicyEnumWrapper) {
            self.classificationType = classificationType
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .classificationChangePolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsClassificationChangePolicyDetails.Tag,
            classificationType: Dropbox.TeamLogClassificationType,
            newValue: Dropbox.TeamLogClassificationPolicyEnumWrapper,
            previousValue: Dropbox.TeamLogClassificationPolicyEnumWrapper
        ) {
            self.tag = tag
            self.classificationType = classificationType
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsClassificationChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsClassificationChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case classificationChangePolicyDetails = "classification_change_policy_details"
    }
}

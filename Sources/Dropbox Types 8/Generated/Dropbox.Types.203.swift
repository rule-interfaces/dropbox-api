import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_7
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsWatermarkingPolicyChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsWatermarkingPolicyChangedDetails.Tag
        public var newValue: Dropbox.TeamLogWatermarkingPolicy
        public var previousValue: Dropbox.TeamLogWatermarkingPolicy

        public init(newValue: Dropbox.TeamLogWatermarkingPolicy, previousValue: Dropbox.TeamLogWatermarkingPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .watermarkingPolicyChangedDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsWatermarkingPolicyChangedDetails.Tag, newValue: Dropbox.TeamLogWatermarkingPolicy, previousValue: Dropbox.TeamLogWatermarkingPolicy) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsWatermarkingPolicyChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsWatermarkingPolicyChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case watermarkingPolicyChangedDetails = "watermarking_policy_changed_details"
    }
}

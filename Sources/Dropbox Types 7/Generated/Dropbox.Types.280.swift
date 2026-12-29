import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsPermanentDeleteChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsPermanentDeleteChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogContentPermanentDeletePolicy
        public var previousValue: Dropbox.TeamLogContentPermanentDeletePolicy?

        public init(newValue: Dropbox.TeamLogContentPermanentDeletePolicy, previousValue: Dropbox.TeamLogContentPermanentDeletePolicy? = nil) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .permanentDeleteChangePolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsPermanentDeleteChangePolicyDetails.Tag,
            newValue: Dropbox.TeamLogContentPermanentDeletePolicy,
            previousValue: Dropbox.TeamLogContentPermanentDeletePolicy?
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsPermanentDeleteChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsPermanentDeleteChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permanentDeleteChangePolicyDetails = "permanent_delete_change_policy_details"
    }
}

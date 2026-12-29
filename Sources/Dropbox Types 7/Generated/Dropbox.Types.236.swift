import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDataPlacementRestrictionChangePolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDataPlacementRestrictionChangePolicyDetails.Tag
        public var newValue: Dropbox.TeamLogPlacementRestriction
        public var previousValue: Dropbox.TeamLogPlacementRestriction

        public init(newValue: Dropbox.TeamLogPlacementRestriction, previousValue: Dropbox.TeamLogPlacementRestriction) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .dataPlacementRestrictionChangePolicyDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsDataPlacementRestrictionChangePolicyDetails.Tag,
            newValue: Dropbox.TeamLogPlacementRestriction,
            previousValue: Dropbox.TeamLogPlacementRestriction
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsDataPlacementRestrictionChangePolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDataPlacementRestrictionChangePolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataPlacementRestrictionChangePolicyDetails = "data_placement_restriction_change_policy_details"
    }
}

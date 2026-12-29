import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsDataPlacementRestrictionSatisfyPolicyDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsDataPlacementRestrictionSatisfyPolicyDetails.Tag
        public var placementRestriction: Dropbox.TeamLogPlacementRestriction

        public init(placementRestriction: Dropbox.TeamLogPlacementRestriction) {
            self.placementRestriction = placementRestriction
            self.tag = .dataPlacementRestrictionSatisfyPolicyDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsDataPlacementRestrictionSatisfyPolicyDetails.Tag, placementRestriction: Dropbox.TeamLogPlacementRestriction) {
            self.tag = tag
            self.placementRestriction = placementRestriction
        }
    }
}

extension Dropbox.TeamLogEventDetailsDataPlacementRestrictionSatisfyPolicyDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsDataPlacementRestrictionSatisfyPolicyDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataPlacementRestrictionSatisfyPolicyDetails = "data_placement_restriction_satisfy_policy_details"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberRemoveExternalIdDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberRemoveExternalIdDetails.Tag
        public var previousValue: String

        public init(previousValue: String) {
            self.previousValue = previousValue
            self.tag = .memberRemoveExternalIdDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberRemoveExternalIdDetails.Tag, previousValue: String) {
            self.tag = tag
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberRemoveExternalIdDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberRemoveExternalIdDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberRemoveExternalIdDetails = "member_remove_external_id_details"
    }
}

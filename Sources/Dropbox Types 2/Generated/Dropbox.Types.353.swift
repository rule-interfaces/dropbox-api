import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsMemberAddExternalIdDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsMemberAddExternalIdDetails.Tag
        public var newValue: String

        public init(newValue: String) {
            self.newValue = newValue
            self.tag = .memberAddExternalIdDetails
        }

        private init(tag: Dropbox.TeamLogEventDetailsMemberAddExternalIdDetails.Tag, newValue: String) {
            self.tag = tag
            self.newValue = newValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsMemberAddExternalIdDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsMemberAddExternalIdDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case memberAddExternalIdDetails = "member_add_external_id_details"
    }
}

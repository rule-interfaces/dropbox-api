import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFederationStatusChangeAdditionalInfoOrganizationName: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFederationStatusChangeAdditionalInfoOrganizationName.Tag
        public var organization: String

        public init(organization: String) {
            self.organization = organization
            self.tag = .organizationName
        }

        private init(tag: Dropbox.TeamLogFederationStatusChangeAdditionalInfoOrganizationName.Tag, organization: String) {
            self.tag = tag
            self.organization = organization
        }
    }
}

extension Dropbox.TeamLogFederationStatusChangeAdditionalInfoOrganizationName.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFederationStatusChangeAdditionalInfoOrganizationName {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationName = "organization_name"
    }
}

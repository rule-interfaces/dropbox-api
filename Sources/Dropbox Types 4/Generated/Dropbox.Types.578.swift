import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogFedExtraDetailsOrganization: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogFedExtraDetailsOrganization.Tag
        public var organization: String

        public init(organization: String) {
            self.organization = organization
            self.tag = .organization
        }

        private init(tag: Dropbox.TeamLogFedExtraDetailsOrganization.Tag, organization: String) {
            self.tag = tag
            self.organization = organization
        }
    }
}

extension Dropbox.TeamLogFedExtraDetailsOrganization.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogFedExtraDetailsOrganization {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}

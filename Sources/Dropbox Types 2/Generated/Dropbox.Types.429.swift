import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectTrustedCollaboratorsListCreatedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListCreatedDetails.Tag
        public var name: String
        public var trustedCollaboratorsListId: String
        public var appsAdded: [String]?
        public var domainsAdded: [String]?
        public var emailsAdded: [String]?

        public init(name: String, trustedCollaboratorsListId: String, appsAdded: [String]? = nil, domainsAdded: [String]? = nil, emailsAdded: [String]? = nil) {
            self.name = name
            self.trustedCollaboratorsListId = trustedCollaboratorsListId
            self.appsAdded = appsAdded
            self.domainsAdded = domainsAdded
            self.emailsAdded = emailsAdded
            self.tag = .protectTrustedCollaboratorsListCreatedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListCreatedDetails.Tag,
            name: String,
            trustedCollaboratorsListId: String,
            appsAdded: [String]?,
            domainsAdded: [String]?,
            emailsAdded: [String]?
        ) {
            self.tag = tag
            self.name = name
            self.trustedCollaboratorsListId = trustedCollaboratorsListId
            self.appsAdded = appsAdded
            self.domainsAdded = domainsAdded
            self.emailsAdded = emailsAdded
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListCreatedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListCreatedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectTrustedCollaboratorsListCreatedDetails = "protect_trusted_collaborators_list_created_details"
    }
}

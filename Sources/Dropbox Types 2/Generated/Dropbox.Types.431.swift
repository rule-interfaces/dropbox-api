import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsProtectTrustedCollaboratorsListModifiedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListModifiedDetails.Tag
        public var name: String
        public var trustedCollaboratorsListId: String
        public var appsAdded: [String]?
        public var appsRemoved: [String]?
        public var domainsAdded: [String]?
        public var domainsRemoved: [String]?
        public var emailsAdded: [String]?
        public var emailsRemoved: [String]?
        public var previousName: String?

        public init(
            name: String,
            trustedCollaboratorsListId: String,
            appsAdded: [String]? = nil,
            appsRemoved: [String]? = nil,
            domainsAdded: [String]? = nil,
            domainsRemoved: [String]? = nil,
            emailsAdded: [String]? = nil,
            emailsRemoved: [String]? = nil,
            previousName: String? = nil
        ) {
            self.name = name
            self.trustedCollaboratorsListId = trustedCollaboratorsListId
            self.appsAdded = appsAdded
            self.appsRemoved = appsRemoved
            self.domainsAdded = domainsAdded
            self.domainsRemoved = domainsRemoved
            self.emailsAdded = emailsAdded
            self.emailsRemoved = emailsRemoved
            self.previousName = previousName
            self.tag = .protectTrustedCollaboratorsListModifiedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListModifiedDetails.Tag,
            name: String,
            trustedCollaboratorsListId: String,
            appsAdded: [String]?,
            appsRemoved: [String]?,
            domainsAdded: [String]?,
            domainsRemoved: [String]?,
            emailsAdded: [String]?,
            emailsRemoved: [String]?,
            previousName: String?
        ) {
            self.tag = tag
            self.name = name
            self.trustedCollaboratorsListId = trustedCollaboratorsListId
            self.appsAdded = appsAdded
            self.appsRemoved = appsRemoved
            self.domainsAdded = domainsAdded
            self.domainsRemoved = domainsRemoved
            self.emailsAdded = emailsAdded
            self.emailsRemoved = emailsRemoved
            self.previousName = previousName
        }
    }
}

extension Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListModifiedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsProtectTrustedCollaboratorsListModifiedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectTrustedCollaboratorsListModifiedDetails = "protect_trusted_collaborators_list_modified_details"
    }
}

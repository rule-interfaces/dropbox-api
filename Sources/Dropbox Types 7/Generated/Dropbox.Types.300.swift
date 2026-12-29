import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventDetailsSignTemplateCreationPermissionChangedDetails: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventDetailsSignTemplateCreationPermissionChangedDetails.Tag
        public var newValue: Dropbox.TeamLogSignTemplateCreationPermissionPolicy
        public var previousValue: Dropbox.TeamLogSignTemplateCreationPermissionPolicy

        public init(newValue: Dropbox.TeamLogSignTemplateCreationPermissionPolicy, previousValue: Dropbox.TeamLogSignTemplateCreationPermissionPolicy) {
            self.newValue = newValue
            self.previousValue = previousValue
            self.tag = .signTemplateCreationPermissionChangedDetails
        }

        private init(
            tag: Dropbox.TeamLogEventDetailsSignTemplateCreationPermissionChangedDetails.Tag,
            newValue: Dropbox.TeamLogSignTemplateCreationPermissionPolicy,
            previousValue: Dropbox.TeamLogSignTemplateCreationPermissionPolicy
        ) {
            self.tag = tag
            self.newValue = newValue
            self.previousValue = previousValue
        }
    }
}

extension Dropbox.TeamLogEventDetailsSignTemplateCreationPermissionChangedDetails.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventDetailsSignTemplateCreationPermissionChangedDetails {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signTemplateCreationPermissionChangedDetails = "sign_template_creation_permission_changed_details"
    }
}

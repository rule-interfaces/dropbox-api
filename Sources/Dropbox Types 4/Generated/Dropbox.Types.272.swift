import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeSignTemplateCreationPermissionChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeSignTemplateCreationPermissionChanged.Tag
        public var description: String

        public init(description: String) {
            self.description = description
            self.tag = .signTemplateCreationPermissionChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeSignTemplateCreationPermissionChanged.Tag, description: String) {
            self.tag = tag
            self.description = description
        }
    }
}

extension Dropbox.TeamLogEventTypeSignTemplateCreationPermissionChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeSignTemplateCreationPermissionChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signTemplateCreationPermissionChanged = "sign_template_creation_permission_changed"
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgSignTemplateCreationPermissionChanged: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgSignTemplateCreationPermissionChanged.Tag

        public init() {
            self.tag = .signTemplateCreationPermissionChanged
        }

        private init(tag: Dropbox.TeamLogEventTypeArgSignTemplateCreationPermissionChanged.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgSignTemplateCreationPermissionChanged.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgSignTemplateCreationPermissionChanged {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signTemplateCreationPermissionChanged = "sign_template_creation_permission_changed"
    }
}

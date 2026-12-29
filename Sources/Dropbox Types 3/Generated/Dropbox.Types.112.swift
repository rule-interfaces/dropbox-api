import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogEventTypeArgProtectTrustedCollaboratorsListModified: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListModified.Tag

        public init() {
            self.tag = .protectTrustedCollaboratorsListModified
        }

        private init(tag: Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListModified.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListModified.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogEventTypeArgProtectTrustedCollaboratorsListModified {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectTrustedCollaboratorsListModified = "protect_trusted_collaborators_list_modified"
    }
}

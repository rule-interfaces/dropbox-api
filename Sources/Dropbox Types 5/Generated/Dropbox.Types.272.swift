import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSharedLinkDefaultPermissionsPolicyEdit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyEdit.Tag

        public init() {
            self.tag = .edit
        }

        private init(tag: Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyEdit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyEdit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyEdit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case edit
    }
}

import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSharedLinkDefaultPermissionsPolicyView: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyView.Tag

        public init() {
            self.tag = .view
        }

        private init(tag: Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyView.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyView.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyView {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case view
    }
}

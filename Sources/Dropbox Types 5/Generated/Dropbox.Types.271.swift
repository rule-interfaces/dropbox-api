import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamPoliciesSharedLinkDefaultPermissionsPolicyDefault: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyDefault.Tag

        public init() {
            self.tag = .`default`
        }

        private init(tag: Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyDefault.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyDefault.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamPoliciesSharedLinkDefaultPermissionsPolicyDefault {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `default`
    }
}

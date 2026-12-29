import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharedLinkDefaultPermissionsPolicyView: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyView.Tag

        public init() {
            self.tag = .view
        }

        private init(tag: Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyView.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyView.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyView {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case view
    }
}

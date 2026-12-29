import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamLogSharedLinkDefaultPermissionsPolicyEdit: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyEdit.Tag

        public init() {
            self.tag = .edit
        }

        private init(tag: Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyEdit.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyEdit.Tag {
    public var description: String { rawValue }
}

extension Dropbox.TeamLogSharedLinkDefaultPermissionsPolicyEdit {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case edit
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingPermissionDeniedReasonRestrictedByParentFolder: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingPermissionDeniedReasonRestrictedByParentFolder.Tag

        public init() {
            self.tag = .restrictedByParentFolder
        }

        private init(tag: Dropbox.SharingPermissionDeniedReasonRestrictedByParentFolder.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingPermissionDeniedReasonRestrictedByParentFolder.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingPermissionDeniedReasonRestrictedByParentFolder {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case restrictedByParentFolder = "restricted_by_parent_folder"
    }
}

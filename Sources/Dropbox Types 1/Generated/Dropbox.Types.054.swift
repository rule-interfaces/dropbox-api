import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake)
    public struct SharingMemberSelectorDropboxId: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingMemberSelectorDropboxId.Tag
        public var dropboxId: String?

        public init(dropboxId: String? = nil) {
            self.dropboxId = dropboxId
            self.tag = .dropboxId
        }

        private init(tag: Dropbox.SharingMemberSelectorDropboxId.Tag, dropboxId: String?) {
            self.tag = tag
            self.dropboxId = dropboxId
        }
    }
}

extension Dropbox.SharingMemberSelectorDropboxId.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingMemberSelectorDropboxId {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dropboxId = "dropbox_id"
    }
}

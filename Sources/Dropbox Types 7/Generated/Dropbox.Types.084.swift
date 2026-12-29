import Coder_Macros
public import Dropbox_Types_1
public import Dropbox_Types_5
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingShareFolderErrorTooManyMounts: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingShareFolderErrorTooManyMounts.Tag
        public var tooManyMounts: Dropbox.SharingTooManyMountsError

        public init(tooManyMounts: Dropbox.SharingTooManyMountsError) {
            self.tooManyMounts = tooManyMounts
            self.tag = .tooManyMounts
        }

        private init(tag: Dropbox.SharingShareFolderErrorTooManyMounts.Tag, tooManyMounts: Dropbox.SharingTooManyMountsError) {
            self.tag = tag
            self.tooManyMounts = tooManyMounts
        }
    }
}

extension Dropbox.SharingShareFolderErrorTooManyMounts.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingShareFolderErrorTooManyMounts {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tooManyMounts = "too_many_mounts"
    }
}

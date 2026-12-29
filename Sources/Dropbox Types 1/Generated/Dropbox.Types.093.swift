import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionSetAccessInheritance: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionSetAccessInheritance.Tag

        public init() {
            self.tag = .setAccessInheritance
        }

        private init(tag: Dropbox.SharingFolderActionSetAccessInheritance.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionSetAccessInheritance.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionSetAccessInheritance {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case setAccessInheritance = "set_access_inheritance"
    }
}

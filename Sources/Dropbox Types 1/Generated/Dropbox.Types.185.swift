import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaperAddPaperDocUserResultPermissionAlreadyGranted: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.PaperAddPaperDocUserResultPermissionAlreadyGranted.Tag

        public init() {
            self.tag = .permissionAlreadyGranted
        }

        private init(tag: Dropbox.PaperAddPaperDocUserResultPermissionAlreadyGranted.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.PaperAddPaperDocUserResultPermissionAlreadyGranted.Tag {
    public var description: String { rawValue }
}

extension Dropbox.PaperAddPaperDocUserResultPermissionAlreadyGranted {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permissionAlreadyGranted = "permission_already_granted"
    }
}

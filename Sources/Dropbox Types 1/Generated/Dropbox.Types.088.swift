import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingFolderActionLeaveACopy: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingFolderActionLeaveACopy.Tag

        public init() {
            self.tag = .leaveACopy
        }

        private init(tag: Dropbox.SharingFolderActionLeaveACopy.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingFolderActionLeaveACopy.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingFolderActionLeaveACopy {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case leaveACopy = "leave_a_copy"
    }
}

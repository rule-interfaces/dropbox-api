import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharingFileAccessErrorInsideOsxPackage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharingFileAccessErrorInsideOsxPackage.Tag

        public init() {
            self.tag = .insideOsxPackage
        }

        private init(tag: Dropbox.SharingSharingFileAccessErrorInsideOsxPackage.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharingFileAccessErrorInsideOsxPackage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharingFileAccessErrorInsideOsxPackage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insideOsxPackage = "inside_osx_package"
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorIsOsxPackage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorIsOsxPackage.Tag

        public init() {
            self.tag = .isOsxPackage
        }

        private init(tag: Dropbox.SharingSharePathErrorIsOsxPackage.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorIsOsxPackage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorIsOsxPackage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case isOsxPackage = "is_osx_package"
    }
}

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingSharePathErrorInsideOsxPackage: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingSharePathErrorInsideOsxPackage.Tag

        public init() {
            self.tag = .insideOsxPackage
        }

        private init(tag: Dropbox.SharingSharePathErrorInsideOsxPackage.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingSharePathErrorInsideOsxPackage.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingSharePathErrorInsideOsxPackage {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insideOsxPackage = "inside_osx_package"
    }
}

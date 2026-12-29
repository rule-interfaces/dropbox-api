import Coder_Macros
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingViewerInfoPolicyDisabled: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.SharingViewerInfoPolicyDisabled.Tag

        public init() {
            self.tag = .disabled
        }

        private init(tag: Dropbox.SharingViewerInfoPolicyDisabled.Tag) {
            self.tag = tag
        }
    }
}

extension Dropbox.SharingViewerInfoPolicyDisabled.Tag {
    public var description: String { rawValue }
}

extension Dropbox.SharingViewerInfoPolicyDisabled {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case disabled
    }
}

public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharingAudienceExceptions: Hashable, Sendable, JSON.Coded {
        public var count: UInt32
        public var exceptions: [Dropbox.SharingAudienceExceptionContentInfo]

        public init(count: UInt32, exceptions: [Dropbox.SharingAudienceExceptionContentInfo]) {
            self.count = count
            self.exceptions = exceptions
        }
    }
}

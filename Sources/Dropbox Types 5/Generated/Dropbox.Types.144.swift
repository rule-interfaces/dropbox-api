import Coder_Macros
public import Dropbox_Types_1
public import JSON
public import JSON_Macros

extension Dropbox {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsersSpaceAllocationIndividual: Hashable, Sendable, JSON.Coded {
        @Named(".tag")
        public let tag: Dropbox.UsersSpaceAllocationIndividual.Tag
        public var allocated: UInt64

        public init(allocated: UInt64) {
            self.allocated = allocated
            self.tag = .individual
        }

        private init(tag: Dropbox.UsersSpaceAllocationIndividual.Tag, allocated: UInt64) {
            self.tag = tag
            self.allocated = allocated
        }
    }
}

extension Dropbox.UsersSpaceAllocationIndividual.Tag {
    public var description: String { rawValue }
}

extension Dropbox.UsersSpaceAllocationIndividual {
    public enum Tag: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case individual
    }
}

const std = @import("std");

const c = @cImport({
    @cInclude("Judy.h");
});

const Judy1 = @This();
pub const Index = c.Word_t;
pub const Size = c.Word_t;

pub const Judy1Error = error{
    Full,
    NFMax,
    NoMem,
    NullPPArray,
    NonNullPArray,
    NullPIndex,
    NullPValue,
    NotJudy1,
    NotJudyL,
    NotJudySL,
    Unsorted,
    Overrun,
    Corrupt,
    Unknown,
};

root: c.Pvoid_t,

pub fn init() Judy1 {
    return Judy1{.root = null};
}

pub fn deinit(self: *Judy1) !Size {
    var err: c.JError_t = c.JError_t{};
    const result = c.Judy1FreeArray(&self.root, &err);
    try assertError(err);
    std.debug.print("Result: {d}\n", .{result});
    return result;
}

pub fn set(self: *Judy1, index: Index) Judy1Error!bool {
    var err: c.JError_t = c.JError_t{};
    const result = c.Judy1Set(&self.root, index, &err);
    try assertError(err);
    return result == 1;
}

pub fn check(self: *Judy1, index: Index) Judy1Error!bool {
    var err: c.JError_t = c.JError_t{};
    const result = c.Judy1Test(self.root, index, &err);

    try assertError(err);

    return result == 1;
}

pub fn unset(self: *Judy1, index: Index) Judy1Error!bool {
    var err: c.JError_t = c.JError_t{};
    const result = c.Judy1Unset(&self.root, index, &err);

    try assertError(err);

    std.debug.print("Unset: {any}\n", .{result});
    return result == 1;
}

pub fn count(self: *const Judy1, from: Index, to: Index) Judy1Error!Size {
    var err: c.JError_t = c.JError_t{};
    const result = c.Judy1Count(self.root, from, to, &err);

    try assertError(err);

    return result;
}

pub fn memUsed(self: *const Judy1) Size {
    const result = c.Judy1MemUsed(self.root);
    return result;
}

fn assertError(err: c.JError_t) Judy1Error!void {

    const code = err.je_Errno;

    if (code == c.JU_ERRNO_NONE) return;

    return switch (code) {
        c.JU_ERRNO_FULL => Judy1Error.Full,
        // c.JU_ERRNO_NFMAX => Judy1Error.NFMax,
        c.JU_ERRNO_NOMEM => Judy1Error.NoMem,
        c.JU_ERRNO_NULLPPARRAY => Judy1Error.NullPPArray,
        c.JU_ERRNO_NONNULLPARRAY => Judy1Error.NonNullPArray,
        c.JU_ERRNO_NULLPINDEX => Judy1Error.NullPIndex,
        c.JU_ERRNO_NULLPVALUE => Judy1Error.NullPValue,
        c.JU_ERRNO_NOTJUDY1 => Judy1Error.NotJudy1,
        c.JU_ERRNO_NOTJUDYL => Judy1Error.NotJudyL,
        c.JU_ERRNO_NOTJUDYSL => Judy1Error.NotJudySL,
        c.JU_ERRNO_UNSORTED => Judy1Error.Unsorted,
        c.JU_ERRNO_OVERRUN => Judy1Error.Overrun,
        c.JU_ERRNO_CORRUPT => Judy1Error.Corrupt,
        else => Judy1Error.Unknown,
    };
}

const std = @import("std");

const Judy1 = @import("judy_1.zig");
const Index = Judy1.Index;

pub fn main() !void {
    const bit_index: Index = 100;
    var array = Judy1.init();
    defer _ = array.deinit() catch |err| {
        std.debug.print("Error while deinit {any}", .{err});
    };

    _ = try array.set(1);
    _ = try array.set(2);
    _ = try array.set(3);

    const result = try array.set(bit_index);
    std.debug.print("Was set: {any}\n", .{result});

    const count = try array.count(0, 4);
    std.debug.print("Count == {d}\n", .{count});

    var check = try array.check(bit_index);
    std.debug.print("Index {d} == {any}\n", .{bit_index, check});

    check = try array.check(bit_index + 1);
    std.debug.print("Index {d} == {any}\n", .{bit_index + 1, check});

    _ = try array.unset(bit_index);
    check = try array.check(bit_index);
    std.debug.print("Index {d} == {any}\n", .{bit_index, check});

    _ = try array.unset(bit_index);
    check = try array.check(bit_index);
    std.debug.print("Index {d} == {any}\n", .{bit_index, check});

    std.debug.print("Memory used: {d}\n", .{array.memUsed()});
}


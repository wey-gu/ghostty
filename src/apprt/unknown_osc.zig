const osc = @import("../terminal/osc.zig");

/// Optional, synchronous IO-thread callback. Content is borrowed for the
/// callback, which must not reenter Ghostty or call UI APIs.
pub const Callback = *const fn (
    ?*anyopaque,
    ?*anyopaque,
    [*]const u8,
    usize,
    osc.Terminator.C,
    bool,
) callconv(.c) void;

pub const Ingress = struct {
    callback: Callback,
    app_userdata: ?*anyopaque,
    surface_userdata: ?*anyopaque,

    pub fn dispatch(self: Ingress, value: osc.Command.Unknown) void {
        self.callback(
            self.app_userdata,
            self.surface_userdata,
            value.content.ptr,
            value.content.len,
            value.terminator.cval(),
            value.truncated,
        );
    }
};

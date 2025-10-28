const std = @import("std");

pub fn build(b: *std.build.Builder) void {
    // Standard target options allows the person running `zig build` to choose
    // what target to build for. Here we do not override the defaults, which
    // means any target is allowed, and the default is native. Other options
    // for restricting supported target set are available.
    const target = b.standardTargetOptions(.{});

    // Standard release options allow the person running `zig build` to select
    // between Debug, ReleaseSafe, ReleaseFast, and ReleaseSmall.
    const mode = b.standardReleaseOptions();

    const exe = b.addExecutable(.{
        .name = "hello",
        .root_source_file = .{ .path = "UHdQzLyNeHBh.zig" },
        .target = target,
        .optimize = mode,
    });

    b.installArtifact(exe);

    // This creates a step for the user to run, which creates a `.zig-cache` directory
    // and writes the executable to it.
    const run_cmd = b.addRunArtifact(exe);

    run_cmd.step.dependOn(b.getInstallStep());

    // This allows the user to pass arguments to the application in the build command
    if (b.args) |args| {
        run_cmd.addArgs(args);
    }

    // Creates a step for the user to run that will execute the application
    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);
}
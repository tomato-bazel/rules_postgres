def _bison_data_impl(ctx):
    output = ctx.actions.declare_directory(ctx.label.name)
    args = ctx.actions.args()
    args.add(output.path)
    args.add_all(ctx.files.srcs)
    ctx.actions.run_shell(
        inputs = ctx.files.srcs,
        outputs = [output],
        arguments = [args],
        command = """
set -eu
output=$1
shift
for source do
    relative=${source#*/data/}
    test "$relative" != "$source"
    mkdir -p "$output/$(dirname "$relative")"
    cp "$source" "$output/$relative"
done
""",
    )
    return [DefaultInfo(files = depset([output]))]

bison_data = rule(
    implementation = _bison_data_impl,
    attrs = {"srcs": attr.label_list(allow_files = True)},
)

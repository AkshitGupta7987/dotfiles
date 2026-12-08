local shader_dir = os.getenv("HOME") .. "/.config/hypr/shaders/"

-- window opening shader
hl.window_rule({
    name = "shader_open",
    match = { class = ".*"},
    tag = "+shader_open:" .. shader_dir .. "open/voronoi-shatter_open.glsl",
})

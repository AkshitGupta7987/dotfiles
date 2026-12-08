local shader_dir = os.getenv("HOME") .. "/.config/hypr/shaders/"

-- window opening shader
hl.window_rule({
    name = "shader_open",
    match = { class = ".*"},
    tag = "+shader_open:" .. shader_dir .. "open/vhs_open.glsl",
})

-- window close
hl.window_rule({
    name = "close_shader",
    match = { class = ".*"},
    tag = "*shader_close:" .. shader_dir .. "close/vhs_close.glsl"
})

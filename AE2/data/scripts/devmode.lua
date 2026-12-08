print("[AEII] Developer script loaded!")

script.on_render_event(
    Defines.RenderEvents.MOUSE_CONTROL,
    function() end,
    function()
        Graphics.CSurface.GL_SetColor(
            Graphics.GL_Color(1.00, 0.65, 0.00, 1.00)
        )

        Graphics.freetype.easy_print(
            500, 0, 0,
            "AEII - DEVELOPMENT BUILD"
        )
    end
)
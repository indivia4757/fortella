package com.ysoft.fortuneai.foretuneai

import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.util.AttributeSet
import android.view.View
import java.util.Random
import kotlin.math.sin

class SnowView @JvmOverloads constructor(
    context: Context,
    attrs: AttributeSet? = null,
    defStyleAttr: Int = 0
) : View(context, attrs, defStyleAttr) {

    private val paint = Paint().apply {
        color = Color.WHITE
        style = Paint.Style.FILL
        isAntiAlias = true
    }

    private val snowflakes = ArrayList<Snowflake>()
    private val random = Random()
    private val snowCount = 100

    init {
        // Initialize snowflakes only when size is known or in first draw, 
        // but we can pre-fill them with dummy values and reset in onSizeChanged if needed.
        // For simplicity, we'll add them here and set positions in onLayout/onDraw if needed,
        // but let's just spawn them randomly.
        for (i in 0 until snowCount) {
            snowflakes.add(createSnowflake(startAtTop = false))
        }
    }

    private fun createSnowflake(startAtTop: Boolean): Snowflake {
        // We need view width/height. If 0, use arbitrary defaults or wait.
        // We'll use normalized coordinates (0.0 - 1.0) to be size-independent.
        val size = random.nextFloat() * 5 + 5 // Size between 5 and 10 pixels
        val speed = random.nextFloat() * 5 + 2 // Speed
        return Snowflake(
            x = random.nextFloat(), // 0.0 to 1.0
            y = if (startAtTop) -0.1f else random.nextFloat(),
            size = size,
            speed = speed,
            opacity = (random.nextFloat() * 155 + 100).toInt(), // 100-255 alpha
            swayOffset = random.nextFloat() * 2 * Math.PI.toFloat(),
            swaySpeed = random.nextFloat() * 2 + 1
        )
    }

    override fun onDraw(canvas: Canvas) {
        super.onDraw(canvas)

        val width = width.toFloat()
        val height = height.toFloat()

        if (width == 0f || height == 0f) return

        for (i in 0 until snowflakes.size) {
            val flake = snowflakes[i]

            // Update position
            // Move down (speed is in pixels per frame roughly)
            // To make it resolution independent, we could use density, but pixels is fine for simple view.
            flake.y += (0.001f * flake.speed) // Moving in normalized coordinates

            // Sway
            val sway = sin(flake.y * 20 + flake.swayOffset) * 0.0005f * flake.swaySpeed
            flake.x += sway.toFloat()

            // Draw
            paint.alpha = flake.opacity
            
            val dx = flake.x * width
            val dy = flake.y * height

            canvas.drawCircle(dx, dy, flake.size, paint)

            // Reset if off screen
            if (flake.y > 1.1f) {
                snowflakes[i] = createSnowflake(startAtTop = true)
            }
        }

        // Trigger next frame
        invalidate()
    }

    private data class Snowflake(
        var x: Float,
        var y: Float,
        val size: Float,
        val speed: Float,
        val opacity: Int,
        val swayOffset: Float,
        val swaySpeed: Float
    )
}

package com.example.randomapp

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity

class RandomActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main) // You can create a layout file or set content programmatically
        
        // Display a toast message
        Toast.makeText(this, "Hello from Random Activity!", Toast.LENGTH_SHORT).show()
    }
}
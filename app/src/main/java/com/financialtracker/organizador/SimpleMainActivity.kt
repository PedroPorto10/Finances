package com.financialtracker.organizador

import android.Manifest
import android.app.NotificationManager
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.widget.Button
import android.widget.TextView
import android.widget.Toast
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AppCompatActivity
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.ContextCompat
import com.financialtracker.organizador.service.NotificationListenerService

class SimpleMainActivity : AppCompatActivity() {

    private lateinit var statusText: TextView
    private lateinit var permissionButton: Button
    private lateinit var notificationButton: Button
    
    private val notificationPermissionLauncher = registerForActivityResult(
        ActivityResultContracts.RequestPermission()
    ) { isGranted ->
        if (isGranted) {
            updateStatus()
            Toast.makeText(this, "Permissão de notificação concedida!", Toast.LENGTH_SHORT).show()
        } else {
            Toast.makeText(this, "Permissão de notificação negada", Toast.LENGTH_SHORT).show()
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_simple_main)

        setupViews()
        updateStatus()
    }

    private fun setupViews() {
        statusText = findViewById(R.id.status_text)
        permissionButton = findViewById(R.id.permission_button)
        notificationButton = findViewById(R.id.notification_button)

        permissionButton.setOnClickListener {
            requestNotificationPermission()
        }

        notificationButton.setOnClickListener {
            requestNotificationListenerAccess()
        }
    }

    private fun updateStatus() {
        val hasNotificationPermission = hasNotificationPermission()
        val hasNotificationAccess = isNotificationListenerEnabled()
        
        val status = buildString {
            appendLine("🔔 Status das Permissões:")
            appendLine()
            
            if (hasNotificationPermission) {
                appendLine("✅ Permissão de Notificação: OK")
            } else {
                appendLine("❌ Permissão de Notificação: NECESSÁRIA")
            }
            
            if (hasNotificationAccess) {
                appendLine("✅ Acesso às Notificações: OK")
            } else {
                appendLine("❌ Acesso às Notificações: NECESSÁRIO")
            }
            
            appendLine()
            
            if (hasNotificationPermission && hasNotificationAccess) {
                appendLine("🎉 Tudo configurado! O app pode ler as notificações bancárias.")
                appendLine()
                appendLine("📱 Faça uma transação bancária para testar!")
            } else {
                appendLine("⚠️ Configure as permissões para o app funcionar.")
            }
        }
        
        statusText.text = status
        
        permissionButton.text = if (hasNotificationPermission) {
            "✅ Permissão OK"
        } else {
            "🔔 Conceder Permissão"
        }
        
        notificationButton.text = if (hasNotificationAccess) {
            "✅ Acesso OK"
        } else {
            "🔧 Configurar Acesso"
        }
        
        permissionButton.isEnabled = !hasNotificationPermission
        notificationButton.isEnabled = !hasNotificationAccess
    }

    private fun hasNotificationPermission(): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            ContextCompat.checkSelfPermission(
                this,
                Manifest.permission.POST_NOTIFICATIONS
            ) == PackageManager.PERMISSION_GRANTED
        } else {
            NotificationManagerCompat.from(this).areNotificationsEnabled()
        }
    }

    private fun isNotificationListenerEnabled(): Boolean {
        val enabledListeners = Settings.Secure.getString(
            contentResolver,
            "enabled_notification_listeners"
        )
        val packageName = packageName
        return enabledListeners?.contains(packageName) == true
    }

    private fun requestNotificationPermission() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            notificationPermissionLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
        } else {
            // Para versões mais antigas, abrir configurações de notificação
            val intent = Intent().apply {
                action = Settings.ACTION_APP_NOTIFICATION_SETTINGS
                putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
            }
            startActivity(intent)
        }
    }

    private fun requestNotificationListenerAccess() {
        Toast.makeText(
            this, 
            "Encontre 'Organizador Financeiro' e ative o acesso", 
            Toast.LENGTH_LONG
        ).show()
        
        val intent = Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS)
        startActivity(intent)
    }

    override fun onResume() {
        super.onResume()
        updateStatus()
    }
}
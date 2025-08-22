package com.financialtracker.organizador.service

import android.app.Notification
import android.content.Intent
import android.os.IBinder
import android.service.notification.NotificationListenerService
import android.service.notification.StatusBarNotification
import android.util.Log
import android.widget.Toast

class NotificationListenerService : NotificationListenerService() {

    companion object {
        private const val TAG = "NotificationListener"
        
        private val SUPPORTED_BANKS = setOf(
            "com.nu.production",           // Nubank
            "br.com.bradesco",            // Bradesco
            "com.itau",                   // Itaú
            "com.santander.app",          // Santander
            "br.gov.caixa.tem",          // Caixa TEM
            "br.com.bb.android",          // Banco do Brasil
            "com.c6bank.app",             // C6 Bank
            "br.com.c6bank.banking"       // C6 Bank (alternativo)
        )
    }

    override fun onCreate() {
        super.onCreate()
        Log.d(TAG, "NotificationListenerService criado")
        
        // Toast para confirmar que o serviço está funcionando
        Toast.makeText(this, "🎉 Organizador Financeiro ativo!", Toast.LENGTH_SHORT).show()
    }

    override fun onNotificationPosted(sbn: StatusBarNotification) {
        super.onNotificationPosted(sbn)
        
        val packageName = sbn.packageName
        
        // Verificar se é de um banco suportado
        if (!SUPPORTED_BANKS.contains(packageName)) {
            return
        }

        val notification = sbn.notification
        val extras = notification.extras
        
        val title = extras.getCharSequence(Notification.EXTRA_TITLE)?.toString()
        val text = extras.getCharSequence(Notification.EXTRA_TEXT)?.toString()
        val bigText = extras.getCharSequence(Notification.EXTRA_BIG_TEXT)?.toString()
        
        Log.d(TAG, "🏦 Notificação bancária detectada!")
        Log.d(TAG, "Banco: $packageName")
        Log.d(TAG, "Título: $title")
        Log.d(TAG, "Texto: $text")
        Log.d(TAG, "Big Text: $bigText")

        // Mostrar toast quando detectar uma notificação bancária
        val bankName = when (packageName) {
            "com.nu.production" -> "Nubank"
            "br.com.bradesco" -> "Bradesco"
            "com.itau" -> "Itaú"
            "com.santander.app" -> "Santander"
            "br.gov.caixa.tem" -> "Caixa"
            "br.com.bb.android" -> "Banco do Brasil"
            "com.c6bank.app", "br.com.c6bank.banking" -> "C6 Bank"
            else -> "Banco desconhecido"
        }
        
        Toast.makeText(
            this, 
            "💰 Transação detectada: $bankName", 
            Toast.LENGTH_LONG
        ).show()

        // Enviar broadcast para informar que uma transação foi detectada
        val broadcastIntent = Intent("TRANSACTION_DETECTED").apply {
            putExtra("bank", bankName)
            putExtra("title", title)
            putExtra("text", text)
            putExtra("bigText", bigText)
        }
        sendBroadcast(broadcastIntent)
    }

    override fun onNotificationRemoved(sbn: StatusBarNotification) {
        super.onNotificationRemoved(sbn)
    }

    override fun onBind(intent: Intent?): IBinder? {
        return super.onBind(intent)
    }

    override fun onDestroy() {
        super.onDestroy()
        Log.d(TAG, "NotificationListenerService destruído")
    }
}
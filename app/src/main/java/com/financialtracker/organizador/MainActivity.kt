package com.financialtracker.organizador

import android.Manifest
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.pm.PackageManager
import android.os.Build
import android.os.Bundle
import android.provider.Settings
import android.widget.Toast
import androidx.activity.result.contract.ActivityResultContracts
import androidx.appcompat.app.AppCompatActivity
import androidx.core.content.ContextCompat
import androidx.lifecycle.ViewModelProvider
import androidx.recyclerview.widget.LinearLayoutManager
import com.financialtracker.organizador.databinding.ActivityMainBinding
import com.financialtracker.organizador.ui.dashboard.DashboardViewModel
import com.financialtracker.organizador.ui.dashboard.TransactionAdapter

class MainActivity : AppCompatActivity() {

    private lateinit var binding: ActivityMainBinding
    private lateinit var viewModel: DashboardViewModel
    private lateinit var transactionAdapter: TransactionAdapter
    
    private val notificationPermissionLauncher = registerForActivityResult(
        ActivityResultContracts.RequestPermission()
    ) { isGranted ->
        if (isGranted) {
            checkNotificationListenerPermission()
        } else {
            showPermissionDialog()
        }
        updatePermissionStatus()
    }
    
    private val transactionReceiver = object : BroadcastReceiver() {
        override fun onReceive(context: Context?, intent: Intent?) {
            if (intent?.action == "TRANSACTION_DETECTED") {
                viewModel.refreshData()
                val bank = intent.getStringExtra("bank") ?: "Banco"
                Toast.makeText(this@MainActivity, "💰 Transação detectada: $bank", Toast.LENGTH_SHORT).show()
            }
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        binding = ActivityMainBinding.inflate(layoutInflater)
        setContentView(binding.root)
        
        setupToolbar()
        setupViewModel()
        setupRecyclerView()
        setupClickListeners()
        checkPermissions()
    }

    private fun setupToolbar() {
        setSupportActionBar(binding.toolbar)
        supportActionBar?.title = "💰 Organizador Financeiro"
    }

    private fun setupViewModel() {
        viewModel = ViewModelProvider(this)[DashboardViewModel::class.java]
        
        viewModel.recentTransactions.observe(this) { transactions ->
            transactionAdapter.submitList(transactions)
            updateEmptyState(transactions.isEmpty())
        }
        
        viewModel.monthlyBalance.observe(this) { balance ->
            binding.cardBalance.textBalance.text = balance.formatted
            binding.cardBalance.textBalance.setTextColor(
                ContextCompat.getColor(this, if (balance.isPositive) R.color.green else R.color.red)
            )
        }
        
        viewModel.monthlyIncome.observe(this) { income ->
            binding.cardIncome.textIncomeValue.text = income.formatted
        }
        
        viewModel.monthlyExpenses.observe(this) { expenses ->
            binding.cardExpenses.textExpensesValue.text = expenses.formatted
        }
        
        viewModel.permissionStatus.observe(this) { status ->
            updatePermissionStatus(status)
        }
    }

    private fun setupRecyclerView() {
        transactionAdapter = TransactionAdapter { transaction ->
            // TODO: Abrir detalhes da transação
        }
        
        binding.recyclerTransactions.apply {
            layoutManager = LinearLayoutManager(this@MainActivity)
            adapter = transactionAdapter
        }
    }

    private fun setupClickListeners() {
        binding.buttonViewTable.setOnClickListener {
            startActivity(Intent(this, TableAnalysisActivity::class.java))
        }
        
        binding.cardPermissions.buttonNotification.setOnClickListener {
            requestNotificationPermission()
        }
        
        binding.cardPermissions.buttonListenerAccess.setOnClickListener {
            requestNotificationListenerAccess()
        }
        
        binding.swipeRefresh.setOnRefreshListener {
            viewModel.refreshData()
            binding.swipeRefresh.isRefreshing = false
        }
    }

    private fun checkPermissions() {
        viewModel.checkPermissions()
        
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            when {
                ContextCompat.checkSelfPermission(this, Manifest.permission.POST_NOTIFICATIONS) 
                    == PackageManager.PERMISSION_GRANTED -> {
                    checkNotificationListenerPermission()
                }
                shouldShowRequestPermissionRationale(Manifest.permission.POST_NOTIFICATIONS) -> {
                    showPermissionDialog()
                }
                else -> {
                    notificationPermissionLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
                }
            }
        } else {
            checkNotificationListenerPermission()
        }
    }

    private fun checkNotificationListenerPermission() {
        val enabledListeners = Settings.Secure.getString(
            contentResolver, "enabled_notification_listeners"
        )
        val hasAccess = enabledListeners?.contains(packageName) == true
        viewModel.updateNotificationListenerStatus(hasAccess)
    }

    private fun requestNotificationPermission() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            notificationPermissionLauncher.launch(Manifest.permission.POST_NOTIFICATIONS)
        } else {
            val intent = Intent().apply {
                action = Settings.ACTION_APP_NOTIFICATION_SETTINGS
                putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
            }
            startActivity(intent)
        }
    }

    private fun requestNotificationListenerAccess() {
        Toast.makeText(this, "Encontre 'Organizador Financeiro' e ative o acesso", Toast.LENGTH_LONG).show()
        startActivity(Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS))
    }

    private fun showPermissionDialog() {
        Toast.makeText(this, "Permissão de notificação é necessária para o funcionamento", Toast.LENGTH_LONG).show()
    }

    private fun updatePermissionStatus(status: DashboardViewModel.PermissionStatus = viewModel.permissionStatus.value ?: DashboardViewModel.PermissionStatus()) {
        if (status.allPermissionsGranted) {
            binding.cardPermissions.root.visibility = android.view.View.GONE
            binding.cardDashboard.root.visibility = android.view.View.VISIBLE
        } else {
            binding.cardPermissions.root.visibility = android.view.View.VISIBLE
            binding.cardDashboard.root.visibility = android.view.View.GONE
            
            binding.cardPermissions.buttonNotification.text = if (status.hasNotificationPermission) "✅ Permissão OK" else "🔔 Conceder Permissão"
            binding.cardPermissions.buttonListenerAccess.text = if (status.hasListenerAccess) "✅ Acesso OK" else "🔧 Configurar Acesso"
            
            binding.cardPermissions.buttonNotification.isEnabled = !status.hasNotificationPermission
            binding.cardPermissions.buttonListenerAccess.isEnabled = !status.hasListenerAccess
        }
    }

    private fun updateEmptyState(isEmpty: Boolean) {
        if (isEmpty) {
            binding.textEmptyState.visibility = android.view.View.VISIBLE
            binding.recyclerTransactions.visibility = android.view.View.GONE
        } else {
            binding.textEmptyState.visibility = android.view.View.GONE
            binding.recyclerTransactions.visibility = android.view.View.VISIBLE
        }
    }

    override fun onResume() {
        super.onResume()
        val filter = IntentFilter("TRANSACTION_DETECTED")
        ContextCompat.registerReceiver(this, transactionReceiver, filter, ContextCompat.RECEIVER_NOT_EXPORTED)
        viewModel.refreshData()
        checkNotificationListenerPermission()
    }

    override fun onPause() {
        super.onPause()
        unregisterReceiver(transactionReceiver)
    }
}
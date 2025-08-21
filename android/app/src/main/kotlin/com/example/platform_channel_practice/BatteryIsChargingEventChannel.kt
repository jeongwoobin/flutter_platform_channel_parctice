import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.util.Log
import com.example.platform_channel_practice.MYTAG
import io.flutter.plugin.common.EventChannel

class BatteryIsChargingEventChannel(context: Context): EventChannel.StreamHandler {

    private var connectReceiver: BroadcastReceiver? = null
    private var disConnectReceiver: BroadcastReceiver? = null
    private val _context: Context = context

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        events?.let { e ->
            Log.d(MYTAG, "onListen")
            connectReceiver = connected(e)
            disConnectReceiver = disConnected(e)
            _context.registerReceiver(connectReceiver, IntentFilter(Intent.ACTION_POWER_CONNECTED))
            _context.registerReceiver(
                disConnectReceiver,
                IntentFilter(Intent.ACTION_POWER_DISCONNECTED)
            )
        }
    }

    override fun onCancel(arguments: Any?) {

        Log.d(MYTAG, "onCancel")
        _context.unregisterReceiver(connectReceiver)
        _context.unregisterReceiver(disConnectReceiver)
        connectReceiver = null
        disConnectReceiver = null
    }

    private fun connected(events: EventChannel.EventSink) : BroadcastReceiver {
        return  object : BroadcastReceiver(){
            override fun onReceive(context: Context?, intent: Intent) {
                Log.d(MYTAG, "connected onReceive")
                events.success(true)
            }
        }
    }

    private fun disConnected(events: EventChannel.EventSink) : BroadcastReceiver {
        return  object : BroadcastReceiver(){
            override fun onReceive(context: Context?, intent: Intent) {
                Log.d(MYTAG, "disConnected onReceive")
                events.success(false)
            }
        }
    }
}
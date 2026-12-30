package com.wavecore.executor;

import android.app.Activity;
import android.os.Bundle;
import android.content.Intent;
import android.net.Uri;
import android.webkit.JavascriptInterface;
import android.webkit.WebChromeClient;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Toast;

public class MainActivity extends Activity {
  @Override public void onCreate(Bundle state) {
    super.onCreate(state);
    WebView web = new WebView(this);
    web.setBackgroundColor(0xFF080D18);
    web.getSettings().setJavaScriptEnabled(true);
    web.getSettings().setDomStorageEnabled(true);
    web.addJavascriptInterface(new ReturnBridge(), "WaveCore");
    web.setWebViewClient(new WebViewClient());
    web.setWebChromeClient(new WebChromeClient());
    setContentView(web);
    web.loadUrl("file:///android_asset/index.html");
  }

  private class ReturnBridge {
    @JavascriptInterface
    public void returnToDynaWave(String sessionId) {
      if (sessionId == null || !sessionId.matches("[A-Za-z0-9-]{16,80}")) {
        runOnUiThread(() -> Toast.makeText(MainActivity.this, "Invalid DYNAWAVE session", Toast.LENGTH_SHORT).show());
        return;
      }
      runOnUiThread(() -> {
        try {
          Intent intent = new Intent(Intent.ACTION_VIEW,
              Uri.parse("dynawave://wavecore-connected?sessionId=" + Uri.encode(sessionId)));
          intent.setPackage("com.dynawave.game");
          startActivity(intent);
        } catch (Exception e) {
          Toast.makeText(MainActivity.this, "Install or open DYNAWAVE to return.", Toast.LENGTH_LONG).show();
        }
      });
    }
  }
}
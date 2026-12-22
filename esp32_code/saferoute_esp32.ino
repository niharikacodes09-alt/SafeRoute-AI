#include <WiFi.h>
#include <HTTPClient.h>
#include <WiFiClientSecure.h>

// 1. SIRF IN DO LINES MEIN APNA HOTSPOT NAME AUR PASSWORD DAALEIN:
const char* ssid = "YOUR_WIFI_SSID";
const char* password = "YOUR_WIFI_PASSWORD";

// 2. EXACT FIREBASE URL (ISME KOI CHANGE NA KAREIN):
String firebaseUrl = String("https://saferoute-ai-232e0-default-rtdb.") + "asia-southeast1." + "firebasedatabase.app/live_alert/timestamp.json";

const int ledPin = 2; // GPIO 2 (D2)
String lastTimestamp = "";
unsigned long alertStartTime = 0;
bool isAlertActive = false;

void setup() {
  Serial.begin(115200);
  pinMode(ledPin, OUTPUT);
  digitalWrite(ledPin, LOW);

  WiFi.begin(ssid, password);
  Serial.print("Wi-Fi se connect ho raha hai");
  while (WiFi.status() != WL_CONNECTED) {
    delay(500);
    Serial.print(".");
  }
  Serial.println("\nWi-Fi Connected!");

  // Startup test: 1 second ke liye chaaron Red LEDs jalengi
  digitalWrite(ledPin, HIGH);
  delay(1000);
  digitalWrite(ledPin, LOW);
}

void loop() {
  if (isAlertActive && (millis() - alertStartTime >= 5000)) {
    digitalWrite(ledPin, LOW);
    isAlertActive = false;
    Serial.println("5 sec poore - LED OFF");
  }

  if (WiFi.status() == WL_CONNECTED) {
    WiFiClientSecure client;
    client.setInsecure();

    HTTPClient http;
    http.begin(client, firebaseUrl);
    int httpCode = http.GET();

    if (httpCode == 200) {
      String currentTimestamp = http.getString();
      currentTimestamp.trim();

      if (lastTimestamp == "") {
        lastTimestamp = currentTimestamp;
      } 
      else if (currentTimestamp != "null" && currentTimestamp != lastTimestamp) {
        lastTimestamp = currentTimestamp;
        digitalWrite(ledPin, HIGH);
        alertStartTime = millis();
        isAlertActive = true;
        Serial.println("HAZARD DETECTED! Red LEDs ON for 5 seconds.");
      }
    }
    http.end();
  }

  delay(450);
}

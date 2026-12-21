#!/bin/sh

PLUGIN_DIR="/usr/lib/enigma2/python/Plugins/Extensions/FreePanelDMOS"
BASE_URL="https://raw.githubusercontent.com/tarek1902/FreePanelDMOS/refs/heads/main/"

echo "========================================="
echo "    Installing smartpanelfree..."
echo "========================================="

# حذف المجلد القديم لضمان نظافة التثبيت
rm -rf "$PLUGIN_DIR"

# إنشاء كافة المجلدات والهيكلية الأساسية والفرعية للصور والأقسام
mkdir -p "$PLUGIN_DIR"
mkdir -p "$PLUGIN_DIR/images"
mkdir -p "$PLUGIN_DIR/locale/ar/LC_MESSAGES"
echo "Downloading plugin core files..."
wget -O "$PLUGIN_DIR/plugin.py" "$BASE_URL/plugin.py"
wget -O "$PLUGIN_DIR/plugin.pyo" "$BASE_URL/plugin.pyo"
wget -O "$PLUGIN_DIR/icon.png" "$BASE_URL/icon.png"
wget -O "$PLUGIN_DIR/__init__.py" "$BASE_URL/__init__.py"
wget -O "$PLUGIN_DIR/__init__.pyo" "$BASE_URL/__init__.pyo"
wget -O "$PLUGIN_DIR/Console.py" "$BASE_URL/Console.py"
wget -O "$PLUGIN_DIR/Console.pyo" "$BASE_URL/Console.pyo"


echo "Downloading section icons..."
wget -O "$PLUGIN_DIR/images/background.png" "$BASE_URL/images/background.png"
wget -O "$PLUGIN_DIR/images/checked.png" "$BASE_URL/images/checked.png"
wget -O "$PLUGIN_DIR/images/unchecked.png" "$BASE_URL/images/unchecked.png"
wget -O "$PLUGIN_DIR/images/background.png" "$BASE_URL/images/background.png"
wget -O "$PLUGIN_DIR/images/checked.png" "$BASE_URL/images/checked.png"
wget -O "$PLUGIN_DIR/images/unchecked.png" "$BASE_URL/images/unchecked.png"
wget -O "$PLUGIN_DIR/images/background.png" "$BASE_URL/images/background.png"
wget -O "$PLUGIN_DIR/images/checked.png" "$BASE_URL/images/checked.png"
wget -O "$PLUGIN_DIR/images/unchecked.png" "$BASE_URL/images/unchecked.png"
wget -O "$PLUGIN_DIR/images/background.png" "$BASE_URL/images/background.png"
wget -O "$PLUGIN_DIR/images/checked.png" "$BASE_URL/images/checked.png"
wget -O "$PLUGIN_DIR/images/unchecked.png" "$BASE_URL/images/unchecked.png"
wget -O "$PLUGIN_DIR/images/background.png" "$BASE_URL/images/background.png"
wget -O "$PLUGIN_DIR/images/checked.png" "$BASE_URL/images/checked.png"
wget -O "$PLUGIN_DIR/locale/ar/LC_MESSAGES/EmilPanelPro.mo" "$BASE_URL/locale/ar/LC_MESSAGES/EmilPanelPro.mo"
wget -O "$PLUGIN_DIR/locale/ar/LC_MESSAGES/EmilPanelPro.po" "$BASE_URL/locale/ar/LC_MESSAGES/EmilPanelPro.po"

# تنظيف ملفات البايثون المؤقتة
find "$PLUGIN_DIR" -name "*.pyc" -delete 2>/dev/null
find "$PLUGIN_DIR" -name "__pycache__" -exec rm -rf {} \; 2>/dev/null

# منح الصلاحيات الكاملة
chmod -R 755 "$PLUGIN_DIR"

sync

echo "Restarting Enigma2..."
sleep 2
killall -9 enigma2

exit 0

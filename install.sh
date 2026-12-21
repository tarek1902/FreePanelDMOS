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
wget -O "$PLUGIN_DIR/FreePanelDMOS.png" "$BASE_URL/FreePanelDMOS.png"
wget -O "$PLUGIN_DIR/__init__.py" "$BASE_URL/__init__.py"
wget -O "$PLUGIN_DIR/__init__.pyo" "$BASE_URL/__init__.pyo"
wget -O "$PLUGIN_DIR/Console.py" "$BASE_URL/Console.py"
wget -O "$PLUGIN_DIR/Console.pyo" "$BASE_URL/Console.pyo"


echo "Downloading section icons..."
wget -O "$PLUGIN_DIR/images/background.png" "$BASE_URL/images/background.png"
wget -O "$PLUGIN_DIR/images/back.png" "$BASE_URL/images/back.png"
wget -O "$PLUGIN_DIR/images/backup.png" "$BASE_URL/images/backup.png"
wget -O "$PLUGIN_DIR/images/Blank.png" "$BASE_URL/images/Blank.png"
wget -O "$PLUGIN_DIR/images/blue.png" "$BASE_URL/images/blue.png"
wget -O "$PLUGIN_DIR/images/bootlogo.png" "$BASE_URL/images/bootlogo.png"
wget -O "$PLUGIN_DIR/images/channels.png" "$BASE_URL/images/channels.png"
wget -O "$PLUGIN_DIR/images/emilpanel.png" "$BASE_URL/images/emilpanel.png"
wget -O "$PLUGIN_DIR/images/empty_icon.png" "$BASE_URL/images/empty_icon.png"
wget -O "$PLUGIN_DIR/images/emu.png" "$BASE_URL/images/emu.png"
wget -O "$PLUGIN_DIR/images/feeds.png" "$BASE_URL/images/feeds.png"
wget -O "$PLUGIN_DIR/images/green.png" "$BASE_URL/images/green.png"
wget -O "$PLUGIN_DIR/images/link.png" "$BASE_URL/images/link.png"
wget -O "$PLUGIN_DIR/images/media.png" "$BASE_URL/images/media.png"
wget -O "$PLUGIN_DIR/imagesmultiboot.png" "$BASE_URL/images/multiboot.png"
wget -O "$PLUGIN_DIR/images/multistalker.png" "$BASE_URL/images/multistalker.png"
wget -O "$PLUGIN_DIR/images/checked.png" "$BASE_URL/images/checked.png"
wget -O "$PLUGIN_DIR/images/multistalker.png" "$BASE_URL/images/multistalker.png"
wget -O "$PLUGIN_DIR/images/checked.png" "$BASE_URL/images/checked.png"
wget -O "$PLUGIN_DIR/images/multistalkerpro.png" "$BASE_URL/images/multistalkerpro.png"
wget -O "$PLUGIN_DIR/images/noplugin.png" "$BASE_URL/images/noplugin.png"
wget -O "$PLUGIN_DIR/images/multistalker.png" "$BASE_URL/images/multistalker.png"
wget -O "$PLUGIN_DIR/images/openatv_icon.png" "$BASE_URL/images/openatv_icon.png"
wget -O "$PLUGIN_DIR/images/openbh_icon.png" "$BASE_URL/images/openbh_icon.png"
wget -O "$PLUGIN_DIR/images/openspa.png" "$BASE_URL/images/openspa.png"
wget -O "$PLUGIN_DIR/images/openvix.png" "$BASE_URL/images/openvix.png"
wget -O "$PLUGIN_DIR/images/panel.png" "$BASE_URL/images/panel.png"
wget -O "$PLUGIN_DIR/images/panels.png" "$BASE_URL/images/multistalker.png"
wget -O "$PLUGIN_DIR/images/checked.png" "$BASE_URL/images/checked.png"
wget -O "$PLUGIN_DIR/images/multistalkerpro.png" "$BASE_URL/images/panels.png"
wget -O "$PLUGIN_DIR/images/pic_frame2.png" "$BASE_URL/images/pic_frame2.png"
wget -O "$PLUGIN_DIR/images/picon.png" "$BASE_URL/images/picon.png"
wget -O "$PLUGIN_DIR/images/plugins.png" "$BASE_URL/images/plugins.png"
wget -O "$PLUGIN_DIR/images/red.png" "$BASE_URL/images/red.png"
wget -O "$PLUGIN_DIR/images/remove.png" "$BASE_URL/images/remove.png"
wget -O "$PLUGIN_DIR/images/selected.png" "$BASE_URL/images/selected.png"
wget -O "$PLUGIN_DIR/images/skins.png" "$BASE_URL/images/skins.png"
wget -O "$PLUGIN_DIR/images/system.png" "$BASE_URL/images/system.png"
wget -O "$PLUGIN_DIR/images/tools.png" "$BASE_URL/images/tools.png"
wget -O "$PLUGIN_DIR/images/unselected.png" "$BASE_URL/images/unselected.png"
wget -O "$PLUGIN_DIR/images/yellow.png" "$BASE_URL/images/yellow.png"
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

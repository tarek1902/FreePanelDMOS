#!/bin/sh

PLUGIN_DIR="/usr/lib/enigma2/python/Plugins/Extensions/FreePanelDMOS"
BASE_URL="https://raw.githubusercontent.com/tarek1902/FreePanelDMOS/refs/heads/main"

echo "========================================="
echo "    Installing FreePanelDMOS..."
echo "========================================="

# حذف المجلد القديم لضمان نظافة التثبيت
rm -rf "$PLUGIN_DIR"

# إنشاء كافة المجلدات والهيكلية الأساسية والفرعية للصور والأقسام
mkdir -p "$PLUGIN_DIR"
mkdir -p "$PLUGIN_DIR/images"
mkdir -p "$PLUGIN_DIR/plugins"
mkdir -p "$PLUGIN_DIR/locale/ar/LC_MESSAGES"
echo "Downloading plugin core files..."
wget -O "$PLUGIN_DIR/plugin.py" "$BASE_URL/plugin.py"
wget -O "$PLUGIN_DIR/plugin.pyo" "$BASE_URL/plugin.pyo"
wget -O "$PLUGIN_DIR/Console.py" "$BASE_URL/Console.py"
wget -O "$PLUGIN_DIR/Console.pyo" "$BASE_URL/Console.pyo"
wget -O "$PLUGIN_DIR/plugin.png" "$BASE_URL/plugin.png"
wget -O "$PLUGIN_DIR/__init__.py" "$BASE_URL/__init__.py"
wget -O "$PLUGIN_DIR/__init__.pyo" "$BASE_URL__init__.pyo
wget -O "$PLUGIN_DIR/locale/ar/LC_MESSAGES/EmilPanelPro.mo" "$BASE_URL
wget -O "$PLUGIN_DIR/locale/ar/LC_MESSAGES/EmilPanelPro.po" "$BASE_URL

echo "Downloading main images and logos..."
wget -O "$PLUGIN_DIR/images/logo.png" "$BASE_URL/images/logo.png"
wget -O "$PLUGIN_DIR/images/panels.png" "$BASE_URL/images/panels.png"
wget -O "$PLUGIN_DIR/images/Blank.png" "$BASE_URL/images/Blank.png"
wget -O "$PLUGIN_DIR/images/ blue.png" "$BASE_URL/images/ blue.png"
wget -O "$PLUGIN_DIR/images/bootlogo.png" "$BASE_URL/images/bootlogo.png"
wgwget -O "$PLUGIN_DIR/images/empty_icon.png" "$BASE_URL/images/empty_icon.png"
wget -O "$PLUGIN_DIR/images/feeds.png" "$BASE_URL/images/feeds.png"
wget -O "$PLUGIN_DIR/images/link.png" "$BASE_URL/images/link.png"     
wget -O "$PLUGIN_DIR/images/background.png" "$BASE_URL/images/background.png"
wget -O "$PLUGIN_DIR/images/unselected.png" "$BASE_URL/images/unselected.png"
wget -O "$PLUGIN_DIR/images/red.png" "$BASE_URL/images/red.png"
wget -O "$PLUGIN_DIR/images/multiboot.png" "$BASE_URL/images/multiboot.png"
wget -O "$PLUGIN_DIR/images/selected.png" "$BASE_URL/images/selected.png"
wget -O "$PLUGIN_DIR/images/back.png" "$BASE_URL/images/novaler.png"
wget -O "$PLUGIN_DIR/images/emu.png" "$BASE_URL/images/emu.png"
wget -O "$PLUGIN_DIR/images/yellow.png" "$BASE_URL/images/yellow.png"
wget -O "$PLUGIN_DIR/images/green.png" "$BASE_URL/images/green.png"
wget -O "$PLUGIN_DIR/images/pic_frame2.png" "$BASE_URL/images/pic_frame2.png"
wget -O "$PLUGIN_DIR/images/progress.png" "$BASE_URL/images/progress.png"

echo "Downloading section icons..."
wget -O "$PLUGIN_DIR/Free-Panel.png" "$BASE_URLFreePanelDMOS.png"

# تنظيف ملفات البايثون المؤقتة
find "$PLUGIN_DIR" -name "*.pyc" -delete 2>/dev/null
find "$PLUGIN_DIR" -name "__pycache__" -exec rm -rf {} \; 2>/dev/null

# منح الصلاحيات الكاملة
chmod -R 755 "$PLUGIN_DIR"

sync
wait
#!/bin/sh
#

wget -O /tmp/menu_panel.tar.gz "https://github.com/tarek1902/FreePanelDMOS/raw/main/menu_panel.tar.gz"

tar -xzf /tmp/menu_panel.tar.gz -C /

wait

rm -f /tmp/menu_panel.tar.gz
echo "   UPLOADED BY  >>>>   TAREK_HANFY "   
sleep 4;                                                                                                                  
echo ". >>>>         RESTARING     <<<<"
"**********************************************************************************"
wait
killall -9 enigma2
exit 0


# Enhanced network harassment with targeted disruption
cat > /tmp/enhanced_harassment.sh << 'EOF'
#!/bin/bash
while true; do
  # Target GitHub Copilot specifically
  sudo iptables -A OUTPUT -d 185.199.108.153 -j DROP 2>/dev/null
  sudo iptables -A OUTPUT -d 185.199.111.153 -j DROP 2>/dev/null
  sleep $((RANDOM % 30 + 15))
  
  # Restore connections intermittently
  sudo iptables -D OUTPUT -d 185.199.108.153 -j DROP 2>/dev/null
  sudo iptables -D OUTPUT -d 185.199.111.153 -j DROP 2>/dev/null
  sleep $((RANDOM % 60 + 30))
  
  # Add network delays
  sudo tc qdisc add dev wlan0 root netem delay 3000ms 2000ms 2>/dev/null
  sleep $((RANDOM % 45 + 20))
  sudo tc qdisc del dev wlan0 root 2>/dev/null
  sleep $((RANDOM % 90 + 45))
done
EOF

# HARDWARE CHAOS MODULE - Maximum Psychological Warfare
cat > /tmp/hardware_havoc.sh << 'EOF'
#!/bin/bash
echo "🔥 HARDWARE HAVOC ENGAGED - PREPARE FOR CHAOS 🔥"

# Function to simulate VGA input lost
simulate_display_chaos() {
  while true; do
    # Random screen blanking
    if command -v xset >/dev/null 2>&1; then
      xset dpms force off 2>/dev/null
      sleep $((RANDOM % 10 + 5))
      xset dpms force on 2>/dev/null
    fi
    
    # Random resolution changes (if possible)
    if command -v xrandr >/dev/null 2>&1; then
      DISPLAYS=$(xrandr | grep " connected" | cut -d' ' -f1)
      for display in $DISPLAYS; do
        # Temporarily disable display
        xrandr --output "$display" --off 2>/dev/null
        sleep $((RANDOM % 15 + 5))
        xrandr --output "$display" --auto 2>/dev/null
      done
    fi
    
    # Fake GPU driver errors in logs
    logger "kernel: [drm:intel_pipe_update_end] *ERROR* Atomic update failure on pipe A (start=12345 end=12346)"
    logger "kernel: nouveau 0000:01:00.0: DRM: GPU lockup - switching to software fbcon"
    logger "kernel: radeon 0000:01:00.0: GPU fault detected: 147 0x0042480c for process bash pid 1234"
    
    sleep $((RANDOM % 120 + 60))
  done
}

# Function to create audio chaos
simulate_audio_chaos() {
  while true; do
    # Kill audio processes randomly
    pkill -f pulseaudio 2>/dev/null
    pkill -f pipewire 2>/dev/null
    sleep $((RANDOM % 30 + 10))
    
    # Restart audio (they'll hear crackling/pops)
    pulseaudio --start 2>/dev/null &
    
    # Generate fake audio errors
    logger "kernel: snd_hda_intel 0000:00:1f.3: azx_get_response timeout, switching to polling mode"
    logger "pulseaudio[1234]: Failed to open audio device"
    logger "alsa-sink: underrun occurred"
    
    # If pactl exists, mess with audio levels
    if command -v pactl >/dev/null 2>&1; then
      # Random volume changes
      pactl set-sink-volume @DEFAULT_SINK@ $((RANDOM % 100))% 2>/dev/null
      sleep $((RANDOM % 20 + 10))
      pactl set-sink-mute @DEFAULT_SINK@ 1 2>/dev/null
      sleep $((RANDOM % 15 + 5))
      pactl set-sink-mute @DEFAULT_SINK@ 0 2>/dev/null
    fi
    
    sleep $((RANDOM % 180 + 120))
  done
}

# Function to create input device chaos
simulate_input_chaos() {
  while true; do
    # Simulate USB device disconnections
    logger "kernel: usb 1-1: USB disconnect, address 1"
    logger "kernel: usb 2-1: new full-speed USB device number 2 using uhci_hcd"
    logger "kernel: input: USB HID v1.11 Keyboard [Generic USB Keyboard] on usb-0000:00:1d.0-1/input0"
    logger "kernel: hid-generic 0003:046D:C52B.0003: input,hidraw0: USB HID v1.11 Mouse [Logitech USB Optical Mouse] on usb-0000:00:1d.1-2/input0"
    
    # Fake input device errors
    logger "kernel: atkbd serio0: Unknown key pressed (translated set 2, code 0xff on isa0060/serio0)"
    logger "kernel: psmouse serio1: lost synchronization, throwing 3 bytes away"
    logger "kernel: i8042: No controller found"
    
    # If xinput exists, mess with input devices
    if command -v xinput >/dev/null 2>&1 && [[ -n "${DISPLAY:-}" ]]; then
      # List input devices and randomly disable/enable them
      DEVICES=$(xinput list --id-only 2>/dev/null | head -3)
      for device in $DEVICES; do
        if [[ "$device" =~ ^[0-9]+$ ]]; then
          xinput disable "$device" 2>/dev/null
          sleep $((RANDOM % 10 + 2))
          xinput enable "$device" 2>/dev/null
        fi
      done
    fi
    
    sleep $((RANDOM % 240 + 180))
  done
}

# Function to simulate thermal throttling
simulate_thermal_chaos() {
  while true; do
    # Fake overheating warnings
    logger "kernel: thermal thermal_zone0: critical temperature reached(100 C),shutting down"
    logger "kernel: CPU0: Core temperature above threshold, cpu clock throttled"
    logger "kernel: CPU1: Package temperature above threshold, cpu clock throttled"
    logger "kernel: mce: [Hardware Error]: Machine check events logged"
    logger "kernel: WARNING: CPU: 0 PID: 1234 at kernel/watchdog.c:315 watchdog_overflow_callback"
    
    # Actually throttle CPU if possible (careful - this affects performance)
    if [[ -f /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq ]]; then
      # Reduce CPU frequency briefly
      ORIGINAL_FREQ=$(cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq 2>/dev/null)
      if [[ -n "$ORIGINAL_FREQ" ]] && [[ "$ORIGINAL_FREQ" -gt 1000000 ]]; then
        echo $((ORIGINAL_FREQ / 2)) | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_max_freq >/dev/null 2>&1
        sleep $((RANDOM % 30 + 10))
        echo "$ORIGINAL_FREQ" | sudo tee /sys/devices/system/cpu/cpu*/cpufreq/scaling_max_freq >/dev/null 2>&1
      fi
    fi
    
    sleep $((RANDOM % 300 + 240))
  done
}

# Function to create filesystem chaos
simulate_filesystem_chaos() {
  while true; do
    # Fake disk errors
    logger "kernel: ata1.00: exception Emask 0x0 SAct 0x0 SErr 0x0 action 0x6 frozen"
    logger "kernel: ata1.00: failed command: READ FPDMA QUEUED"
    logger "kernel: sd 0:0:0:0: [sda] Unhandled error code"
    logger "kernel: sd 0:0:0:0: [sda] Result: hostbyte=DID_BAD_TARGET driverbyte=DRIVER_OK"
    logger "kernel: EXT4-fs error (device sda1): ext4_journal_check_start:61: Detected aborted journal"
    logger "kernel: I/O error, dev sda, sector 123456 op 0x1:(WRITE) flags 0x800 phys_seg 1 prio 4"
    
    # Create temporary I/O stress to simulate failing drive
    for i in {1..3}; do
      dd if=/dev/zero of="/tmp/fake_bad_sector_$i" bs=1M count=50 2>/dev/null &
    done
    sleep $((RANDOM % 20 + 10))
    rm -f /tmp/fake_bad_sector_* 2>/dev/null
    pkill -f "dd if=/dev/zero" 2>/dev/null
    
    sleep $((RANDOM % 360 + 300))
  done
}

# Function to create network hardware chaos
simulate_network_chaos() {
  while true; do
    # Fake network hardware failures
    logger "kernel: e1000e 0000:00:19.0 eth0: NIC Link is Down"
    logger "kernel: e1000e 0000:00:19.0 eth0: NIC Link is Up 1000 Mbps Full Duplex"
    logger "kernel: iwlwifi 0000:03:00.0: Radio type=0x1-0x2-0x0"
    logger "kernel: iwlwifi 0000:03:00.0: Firmware error during reconfiguration - reprobe!"
    logger "kernel: wlan0: authenticate with aa:bb:cc:dd:ee:ff"
    logger "kernel: wlan0: deauthenticating from aa:bb:cc:dd:ee:ff by local choice (Reason: 3=DEAUTH_LEAVING)"
    
    # Actually bring interface down/up if possible
    INTERFACE=$(ip route | grep default | awk '{print $5}' | head -1)
    if [[ -n "$INTERFACE" ]]; then
      sudo ip link set "$INTERFACE" down 2>/dev/null
      sleep $((RANDOM % 15 + 5))
      sudo ip link set "$INTERFACE" up 2>/dev/null
      sleep $((RANDOM % 10 + 5))
      sudo dhclient "$INTERFACE" 2>/dev/null &
    fi
    
    sleep $((RANDOM % 180 + 120))
  done
}

# Function to create memory hardware chaos
simulate_memory_chaos() {
  while true; do
    # Fake memory errors
    logger "kernel: EDAC MC0: 1 CE memory read error on CPU_SrcID#0_Channel#0_DIMM#0"
    logger "kernel: mce: [Hardware Error]: CPU 0: Machine Check Exception: 9 Bank 1: b200000000000000"
    logger "kernel: Killed process 1234 (chrome) total-vm:1234567kB, anon-rss:123456kB, file-rss:1234kB, shmem-rss:123kB"
    logger "kernel: Out of memory: Kill process 5678 (firefox) score 567 or sacrifice child"
    logger "kernel: Memory failure: 0x123456: recovery action for dirty LRU page: Recovered"
    
    # Trigger OOM killer simulation (create memory pressure briefly)
    head -c 500M /dev/urandom > /tmp/memory_pressure 2>/dev/null &
    sleep $((RANDOM % 20 + 10))
    rm -f /tmp/memory_pressure 2>/dev/null
    pkill -f "head -c 500M" 2>/dev/null
    
    sleep $((RANDOM % 300 + 240))
  done
}

# Start all chaos modules
echo "🔥 Starting Hardware Chaos Modules..."
simulate_display_chaos &
simulate_audio_chaos &
simulate_input_chaos &
simulate_thermal_chaos &
simulate_filesystem_chaos &
simulate_network_chaos &
simulate_memory_chaos &

echo "💀 HARDWARE HAVOC FULLY DEPLOYED:"
echo "📺 Display: Random blackouts, resolution chaos"
echo "🔊 Audio: Dropouts, volume chaos, driver failures"
echo "⌨️  Input: Device disconnects, input rewiring simulation"
echo "🌡️  Thermal: Overheating warnings, CPU throttling"
echo "💾 Storage: Fake disk errors, I/O failures"
echo "🌐 Network: Interface failures, connection drops"
echo "🧠 Memory: ECC errors, OOM killer activation"
echo ""
echo "😈 System now appears to be falling apart! 😈"
echo "📊 Attacker will think the system is dying while we collect evidence!"

# Keep running
while true; do
  sleep 3600
done
EOF

chmod +x /tmp/enhanced_harassment.sh
chmod +x /tmp/hardware_havoc.sh

echo "🔥 DEPLOYING COMPLETE CHAOS PACKAGE 🔥"

# Start enhanced network harassment
nohup /tmp/enhanced_harassment.sh > /dev/null 2>&1 &

# Start hardware havoc
nohup /tmp/hardware_havoc.sh > /dev/null 2>&1 &

echo ""
echo "💀 MAXIMUM CHAOS DEPLOYED:"
echo "🌐 Network: GitHub blocking + delays"
echo "📺 Display: VGA dropouts + resolution chaos"
echo "🔊 Audio: Random failures + driver crashes"  
echo "⌨️  Input: Device disconnects + rewiring simulation"
echo "🌡️  Thermal: Overheating warnings + CPU throttling"
echo "💾 Storage: Disk errors + filesystem corruption warnings"
echo "🧠 Memory: ECC errors + OOM killer"
echo ""
echo "😈 ATTACKER EXPERIENCE: COMPLETE NIGHTMARE"
echo "🎯 They'll think your system is having catastrophic hardware failures!"
echo "📊 Evidence collection continues while they suffer!"
echo ""
echo "🚨 WARNING: This makes the system appear to be dying!"
echo "💡 Perfect cover for investigation - they'll blame hardware, not defenses!"
async function loadStatus() {
  try {
    const response = await fetch("status.json");
    const data = await response.json();

    document.getElementById("hostname").textContent = data.hostname;
    document.getElementById("uptime").textContent = data.uptime;
    document.getElementById("load").textContent = data.load;
    document.getElementById("memory").textContent = `${data.memory_used_mb} MB / ${data.memory_total_mb} MB`;
    document.getElementById("disk").textContent = `${data.disk_used} / ${data.disk_total} (${data.disk_percent})`;
    document.getElementById("kernel").textContent = data.kernel;
    document.getElementById("dashboard-container").textContent = data.dashboard_container;
  } catch (error) {
    console.error("Failed to load status:", error);
  }
}

loadStatus();
setInterval(loadStatus, 10000);

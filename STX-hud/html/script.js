window.addEventListener("message", function(event) {
  const data = event.data;
  
  if (data.action === "update") {
  
    const health = Math.max(0, Math.min(100, Math.floor(data.health)));
    const armor = Math.max(0, Math.min(100, Math.floor(data.armor)));

    const healthBar = document.getElementById('healthBar');
    if (healthBar) {
        healthBar.style.width = `${health}%`;
    }

    const segments = document.querySelectorAll('.segment');
    if (segments.length > 0) {
        const activeCount = Math.round((armor / 100) * segments.length);
        segments.forEach((seg, index) => {
          seg.classList.toggle('active', index >= (segments.length - activeCount));
        });
    }

    const ammoElement = document.getElementById('numberammo');
    if (ammoElement && data.ammo !== undefined) {
        ammoElement.innerText = data.ammo;
    }

    const percentText = document.getElementById('percentText');
    if (percentText) {
        percentText.innerHTML = `HEALTH: ${health}% &nbsp;&nbsp; ARMOR: ${armor}%`;
    }
  }
});
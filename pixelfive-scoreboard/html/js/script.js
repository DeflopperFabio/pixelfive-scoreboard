window.addEventListener("message", function(event) {
    if (event.data.action == "showMenu") {
        showMenu(event.data.policeCount, event.data.ambulanceCount, event.data.anwbCount, event.data.playerCount);
    } else if (event.data.action == "updateCounts") {
        updateCounts(event.data.policeCount, event.data.ambulanceCount, event.data.anwbCount, event.data.playerCount);
    } else if (event.data.action == "hideMenu") {
        hideMenu();
    }
});

function showMenu(policeCount, ambulanceCount, anwbCount, playerCount) {
    const menu = document.getElementById("statusMenu");
    updateCounts(policeCount, ambulanceCount, anwbCount, playerCount);

    menu.style.visibility = 'visible';
    menu.style.opacity = '1';

    setTimeout(() => {
        hideMenu();
    }, 5000);
}

function updateCounts(policeCount, ambulanceCount, anwbCount, playerCount) {
    document.getElementById("police-count").innerText = policeCount;
    document.getElementById("ambulance-count").innerText = ambulanceCount;
    document.getElementById("anwb-count").innerText = anwbCount;
    document.getElementById("player-count").innerText = `${playerCount}/128`;
}

function hideMenu() {
    const menu = document.getElementById("statusMenu");
    menu.style.opacity = '0';
    menu.style.visibility = 'hidden';
}

(function () {
  var sidebar = document.getElementById("appSidebar");
  var toggle = document.querySelector(".sidebar-toggle");
  var backdrop = document.querySelector(".sidebar-backdrop");

  if (!sidebar || !toggle || !backdrop) {
    return;
  }

  function setOpen(isOpen) {
    sidebar.classList.toggle("open", isOpen);
    document.body.classList.toggle("sidebar-open", isOpen);
    toggle.setAttribute("aria-expanded", isOpen ? "true" : "false");
    toggle.setAttribute(
      "aria-label",
      isOpen ? "Close navigation" : "Open navigation",
    );
    if (isOpen) {
      backdrop.removeAttribute("tabindex");
    } else {
      backdrop.setAttribute("tabindex", "-1");
    }
  }

  toggle.addEventListener("click", function () {
    setOpen(!sidebar.classList.contains("open"));
  });

  backdrop.addEventListener("click", function () {
    setOpen(false);
    toggle.focus();
  });

  sidebar.addEventListener("click", function (event) {
    if (event.target.closest("a")) {
      setOpen(false);
    }
  });

  document.addEventListener("keydown", function (event) {
    if (event.key === "Escape" && sidebar.classList.contains("open")) {
      setOpen(false);
      toggle.focus();
    }
  });
})();

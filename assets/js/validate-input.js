(() => {
  window.addEventListener("DOMContentLoaded", () => {
    if (window.location.pathname === "/") {
      const userInput = document.querySelector("input[name='user']");
      const signInBtn = document.getElementById("sign-in-btn");

      const passwordVisibleIcon = document.getElementById("password-visible");
      const passwordHiddenIcon = document.getElementById("password-hidden");
      const passwordInput = document.querySelector("input[name='password']");

      let passwordVisible = false; // unnecessary?
      let seenEmailAt = false;

      const checkIfValidLength = () => {
        if (passwordInput.value.length >= 8 && userInput.value.length >= 4) {
          signInBtn.classList.add("cursor-pointer", "bg-indigo-950/90", "hover:bg-indigo-950");
          signInBtn.classList.remove("pointer-events-none");
        } else {
          signInBtn.classList.remove("cursor-pointer", "bg-indigo-950/90", "hover:bg-indigo-950");
          signInBtn.classList.add("pointer-events-none");
        }
      };


      userInput.addEventListener("input", e => {
        let value = e.currentTarget.value;

        if (value.includes("@") && seenEmailAt) value = value.replace(/@$/g, "");
        else if (value.includes("@")) seenEmailAt = true;
        else seenEmailAt = false;
        
        e.currentTarget.value = value.replace(/[\s\u0000-\u001F\u007F\uFEFF/\\?#&=+\u0430\u0410\u24B6<>\[\]{}|]/g, "");
        checkIfValidLength();
      });



      passwordInput.addEventListener("input", e => {
        if (e.currentTarget.value.length >= 1) {
          passwordVisibleIcon.classList.remove("hidden");

            passwordVisibleIcon.addEventListener("click", () => {
              passwordInput.setAttribute("type", "text");
              passwordVisibleIcon.classList.add("hidden");
              passwordHiddenIcon.classList.remove("hidden");
              passwordVisible = true;

              passwordHiddenIcon.addEventListener("click", () => {
                passwordInput.setAttribute("type", "password");
                passwordVisibleIcon.classList.remove("hidden");
                passwordHiddenIcon.classList.add("hidden");
                passwordVisible = false;
              }, {once: true});
            });
        } else {
          passwordVisibleIcon.classList.add("hidden");
        }

        checkIfValidLength();
        e.currentTarget.value = e.currentTarget.value.trim().replace(/[\u0000-\u001F\u007F\uFEFF]/g, "");
      });
    }
  });
})();

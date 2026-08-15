import navbar from "./adminNav.js";
import API_BASE_URL from "./config.js";

let nav = document.getElementById("navbar");
nav.innerHTML = navbar();





function logout() {
    let sessionid = JSON.parse(localStorage.getItem("admin"));
    var requestOptions = {
      method: "POST",
      redirect: "follow",
    };
    console.log(sessionid.uuid);
  
    fetch(`${API_BASE_URL}/logout?key=${sessionid.uuid}`, requestOptions)
      .then((result) => {
        console.log(result);
        console.log("check p1");
        if (result.status >= 204) {
          result.json().then((d) => {
            console.log("check p2");
          });
          sessionStorage.removeItem("admin");
          window.location.href = "login.html";
        }
      })
      .catch((error) => console.log("error", error));
  }
  
  window.addEventListener("load", () => {
    
    document.getElementById("logout-btn").onclick = () => {
      logout();
    };
  });
  
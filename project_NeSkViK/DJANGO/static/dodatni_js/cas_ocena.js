/*Autor:Vanja Milanović 0339/2022*/
document.addEventListener("DOMContentLoaded", function () {
  const tableBody = document.getElementById("rezervacije-body");
  const tableRows = Array.from(tableBody.querySelectorAll("tr"));
  let currentPage = 1;
  const rowsPerPage = 5;
  let sortedRows = [...tableRows];
  let sortOrder = {};
    function parseDateDDMMYYYY(dateStr) {
      const parts = dateStr.split("-");
      if (parts.length !== 3) return new Date("Invalid");
      const [day, month, year] = parts.map(Number);
      return new Date(year, month - 1, day);
    }
  function renderTable(page = 1) {
    tableBody.innerHTML = "";
    const start = (page - 1) * rowsPerPage;
    const end = start + rowsPerPage;
    sortedRows.slice(start, end).forEach(row => tableBody.appendChild(row));
    renderPagination();
  }

  function renderPagination() {
    const paginationDiv = document.getElementById("pagination_cas");
    paginationDiv.innerHTML = "";
    const totalPages = Math.ceil(sortedRows.length / rowsPerPage);
    for (let i = 1; i <= totalPages; i++) {
      const btn = document.createElement("button");
      btn.textContent = i;
      btn.className = "page-btn";
      if (i === currentPage) btn.disabled = true;
      btn.addEventListener("click", () => {
        currentPage = i;
        renderTable(currentPage);
      });
      paginationDiv.appendChild(btn);
    }
  }

      function updateHeaderArrows(sortedIndex, asc) {
      const headers = document.querySelectorAll("#rezervacije-table th.heads");
      headers.forEach((th, i) => {
        th.classList.remove("asc", "desc");
        if (i === sortedIndex) {
          th.classList.add(asc ? "asc" : "desc");
        }
      });
    }

      function sortTable(columnIndex, type = "string") {
      const asc = !sortOrder[columnIndex];
      sortOrder[columnIndex] = asc;

      sortedRows.sort((a, b) => {
        let aText = a.children[columnIndex].textContent.trim();
        let bText = b.children[columnIndex].textContent.trim();

        if (type === "int") {
          aText = parseInt(aText) || 0;
          bText = parseInt(bText) || 0;
        } else if (type === "float") {
          aText = parseFloat(aText) || 0;
          bText = parseFloat(bText) || 0;
        } else if (type === "date") {
          aText = parseDateDDMMYYYY(aText);
          bText = parseDateDDMMYYYY(bText);
        }

        if (aText < bText) return asc ? -1 : 1;
        if (aText > bText) return asc ? 1 : -1;
        return 0;
      });

    updateHeaderArrows(columnIndex, asc);
    renderTable(currentPage);
  }

    document.querySelectorAll("#rezervacije-table th.heads").forEach((th, index) => {
      let type = "string";
      const col = th.dataset.column;
      if (["cena", "ocena"].includes(col)) type = "int";
      if (["datum"].includes(col)) type = "date";
      if (["vremepocetka", "vremekraja", "komentar"].includes(col)) return;
      th.addEventListener("click", () => sortTable(index, type));
    });

  renderTable(currentPage);
  let ids;
  let idc;
  document.querySelectorAll(".button-ocena").forEach(button => {
    button.addEventListener("click", () => {
      const ocenaPrev = button.getAttribute("data-ocena");
      ids=button.getAttribute("data-ids");
      idc=button.getAttribute("data-idc");
      const status=button.getAttribute("data-status")
      if(parseInt(ocenaPrev)==0&&status!="ZAKAZAN"){
         const form = document.getElementById("ocena-form");
         form.style.display = form.style.display === "none" ? "block" : "none";
         form.scrollIntoView({ behavior: "smooth" });
      }
      else{
        const errorDiv = document.getElementById("error");
        if(ocenaPrev!=0){
            errorDiv.textContent = "Ocenjivanje casa neuspesno, vec ste ocenili ovaj cas";
        }
        else{
            errorDiv.textContent = "Ocenjivanje casa neuspesno, cas jos nije odrzan";
        }
        errorDiv.style.display = "block";
        errorDiv.scrollIntoView({behavior: "smooth"});
        setTimeout(() => errorDiv.style.display = "none", 2000);
      }
    });
  });
        const sendBtn=document.getElementById("btocena");
        const form = document.getElementById("ocena-form");
        const oceniUrl = sendBtn.getAttribute("data-url");
        sendBtn.addEventListener("click", () => {
        const form1 = document.getElementById("ocena-form1");
        const data = new FormData(form1);
        data.append("ids",ids)
        data.append("idc",idc)
        fetch(oceniUrl, {
          method: "POST",
          headers: {"X-Requested-With":"XMLHttpRequest", "X-CSRFToken": document.querySelector("[name=csrfmiddlewaretoken]").value},
          body: data
        })
          .then(r => r.json())
          .then(res => {
            if(res.success){
              const successMsgDiv = document.getElementById("success-message");
              const successMsgText = document.getElementById("success-text");
              successMsgText.textContent = "Ocena uspesno uneta!";
              successMsgDiv.style.display = "block";
              const row = document.querySelector(`tr[data-idc="${idc}"][data-ids="${ids}"]`);
              if (row) {
                row.querySelector(".ocena-broj").textContent = data.get("broj");
                row.querySelector(".ocena-komentar").textContent = data.get("komentar");
              }
              setTimeout(() => successMsgDiv.style.display = "none", 2000);
              setTimeout(() => form.style.display = "none", 2000);
            }
            else {
                const errorDiv = document.getElementById("error");
                errorDiv.textContent = "Serverska greska pri unosu ocene";
                errorDiv.style.display = "block";
                errorDiv.scrollIntoView({behavior: "smooth"});
                setTimeout(() => errorDiv.style.display = "none", 2000);
            }
            });
    });
});
import DkLaw.Basic

namespace DkLaw.D.B20240133605
open DkLaw

def law : Law :=
  ⟨"B20240133605", "/eli/lta/2024/1336", "BEKH",
   "Bekendtgørelse om bidragssatser for 2025 til Arbejdsmarkedets Erhvervssikring", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240133605

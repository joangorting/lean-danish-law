import DkLaw.Basic

namespace DkLaw.D.B20260114505
open DkLaw

def law : Law :=
  ⟨"B20260114505", "/eli/lta/2026/1145", "BEKH",
   "Bekendtgørelse om bidragssatser til Arbejdsmarkedets Erhvervssikring for 2027", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260114505

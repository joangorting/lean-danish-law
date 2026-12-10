import DkLaw.Basic

namespace DkLaw.D.B20260022605
open DkLaw

def law : Law :=
  ⟨"B20260022605", "/eli/lta/2026/226", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om overførsel af kompetence fra Justitsministeriets departement til Direktoratet for Kriminalforsorgen i sager om overførsel af domfældte fra Danmark til ", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260022605

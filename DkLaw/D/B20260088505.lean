import DkLaw.Basic

namespace DkLaw.D.B20260088505
open DkLaw

def law : Law :=
  ⟨"B20260088505", "/eli/lta/2026/885", "BEKH",
   "Bekendtgørelse om delegation til Sundhedsstyrelsen og Lægemiddelstyrelsen af adgangen til at udpege kritiske enheder efter CER-loven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260088505

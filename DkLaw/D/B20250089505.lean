import DkLaw.Basic

namespace DkLaw.D.B20250089505
open DkLaw

def law : Law :=
  ⟨"B20250089505", "/eli/lta/2025/895", "BEKH",
   "Bekendtgørelse om kommuners og regioners indberetning af oplysninger om lægesamtaler i forbindelse med stofmisbrugsbehandling, lægelig stofmisbrugsbehandling, frit valg i forbindelse med lægelig stofm", "",
   (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20250089505

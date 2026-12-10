import DkLaw.Basic

namespace DkLaw.D.B20030059305
open DkLaw

def law : Law :=
  ⟨"B20030059305", "/eli/lta/2003/593", "BEKH",
   "Bekendtgørelse om opgørelse af den erstatningsbaserede arbejdsmiljøafgift for 2001 og 2002 (Ophævelse af efterregulering af afgift)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20030059305

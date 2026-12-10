import DkLaw.Basic

namespace DkLaw.D.B19720032605
open DkLaw

def law : Law :=
  ⟨"B19720032605", "/eli/lta/1972/326", "BEKH",
   "Bekendtgørelse om ophævelse af strandbyggelinien på visse kyststrækninger i Ålborg kommune", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19720032605

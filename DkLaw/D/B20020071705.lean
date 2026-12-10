import DkLaw.Basic

namespace DkLaw.D.B20020071705
open DkLaw

def law : Law :=
  ⟨"B20020071705", "/eli/lta/2002/717", "BEKH",
   "Bekendtgørelse om sejlads m.v. på Odense Fjord og Kanal", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020071705

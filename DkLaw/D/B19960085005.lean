import DkLaw.Basic

namespace DkLaw.D.B19960085005
open DkLaw

def law : Law :=
  ⟨"B19960085005", "/eli/lta/1996/850", "BEKH",
   "Bekendtgørelse om kliniske diætisters supplerende praktiske uddannelse", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960085005

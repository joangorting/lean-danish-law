import DkLaw.Basic

namespace DkLaw.D.B19920097005
open DkLaw

def law : Law :=
  ⟨"B19920097005", "/eli/lta/1992/970", "BEKH",
   "Bekendtgørelse om fremgangsmåden ved beregning af de årlige omkostninger i procent i henhold til lov om kreditaftaler", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920097005

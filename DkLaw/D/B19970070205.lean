import DkLaw.Basic

namespace DkLaw.D.B19970070205
open DkLaw

def law : Law :=
  ⟨"B19970070205", "/eli/lta/1997/702", "BEKH",
   "Bekendtgørelse om bevis for køretøjers overensstemmelse med direktiv 96/53/EF(* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970070205

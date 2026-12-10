import DkLaw.Basic

namespace DkLaw.D.B19970053405
open DkLaw

def law : Law :=
  ⟨"B19970053405", "/eli/lta/1997/534", "BEKH",
   "Bekendtgørelse om ikrafftræden af EF-direktiv om udstedelse af licenser til jernbanevirksomheder(* 1)", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19970053405

import DkLaw.Basic

namespace DkLaw.D.B19941400205
open DkLaw

def law : Law :=
  ⟨"B19941400205", "/eli/retsinfo/1994/14002", "BEKH",
   "Bekendtgørelse om Hjarbæk Fjord Vildtreservat(* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19941400205

import DkLaw.Basic

namespace DkLaw.D.B19770029703
open DkLaw

def law : Law :=
  ⟨"B19770029703", "/eli/lta/1977/297", "ANDH",
   "Anordning om afgrænsningen af den kontinentale sokkel i Østersøen mellem Kongeriget Danmark og Forbundsrepublikken Tyskland.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19770029703

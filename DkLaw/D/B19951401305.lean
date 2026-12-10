import DkLaw.Basic

namespace DkLaw.D.B19951401305
open DkLaw

def law : Law :=
  ⟨"B19951401305", "/eli/retsinfo/1995/14013", "BEKH",
   "Bekendtgørelse om Lønnerup Fjord Vildtreservat(* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19951401305

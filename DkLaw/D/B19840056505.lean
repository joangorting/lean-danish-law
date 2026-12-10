import DkLaw.Basic

namespace DkLaw.D.B19840056505
open DkLaw

def law : Law :=
  ⟨"B19840056505", "/eli/lta/1984/565", "BEKH",
   "Bekendtgørelse om vederlag til forsvarere i sager om spiritus- eller promillekørsel, der kan afgøres ved udenretlig vedtagelse(* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19840056505

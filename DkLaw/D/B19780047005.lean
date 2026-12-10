import DkLaw.Basic

namespace DkLaw.D.B19780047005
open DkLaw

def law : Law :=
  ⟨"B19780047005", "/eli/lta/1978/470", "BEKH",
   "Bekendtgørelse om godtgørelse for udgifter til befordring til tiltalte, der frifindes", "",
   (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19780047005

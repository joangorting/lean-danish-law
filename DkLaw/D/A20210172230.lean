import DkLaw.Basic

namespace DkLaw.D.A20210172230
open DkLaw

def law : Law :=
  ⟨"A20210172230", "/eli/lta/2021/1722", "LOVH",
   "Lov om fornyelse af overenskomster og aftaler for sygeplejersker", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20210172230

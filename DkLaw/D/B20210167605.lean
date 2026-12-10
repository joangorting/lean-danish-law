import DkLaw.Basic

namespace DkLaw.D.B20210167605
open DkLaw

def law : Law :=
  ⟨"B20210167605", "/eli/lta/2021/1676", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om i visse tilfælde at fravige retten til at indrejse i Danmark for visse udlændinge som følge af Covid-19", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210167605

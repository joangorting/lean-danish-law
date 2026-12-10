import DkLaw.Basic

namespace DkLaw.D.B20090002305
open DkLaw

def law : Law :=
  ⟨"B20090002305", "/eli/lta/2009/23", "BEKH",
   "Bekendtgørelse om visse forhold vedrørende betinget frakendelse af retten til at beskæftige sig med erhvervsmæssig transport af dyr", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20090002305

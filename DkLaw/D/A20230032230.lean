import DkLaw.Basic

namespace DkLaw.D.A20230032230
open DkLaw

def law : Law :=
  ⟨"A20230032230", "/eli/lta/2023/322", "LOVH",
   "Lov om gennemførelse af dobbeltbeskatningsoverenskomst og tilhørende protokol mellem Kongeriget Danmark og Den Franske Republik", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20230032230

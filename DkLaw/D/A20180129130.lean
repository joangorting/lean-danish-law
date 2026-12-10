import DkLaw.Basic

namespace DkLaw.D.A20180129130
open DkLaw

def law : Law :=
  ⟨"A20180129130", "/eli/lta/2018/1291", "LOVH",
   "Lov om indgåelse af dobbeltbeskatningsoverenskomst og tilhørende protokol mellem Danmark og Armenien", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20180129130

import DkLaw.Basic

namespace DkLaw.D.A20180069230
open DkLaw

def law : Law :=
  ⟨"A20180069230", "/eli/lta/2018/692", "LOVH",
   "Lov om tilgængelighed af offentlige organers websteder og mobilapplikationer", "Webtilgængelighedsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 2⟩, ⟨"§ 6, stk. 1", "4", 3⟩, ⟨"§ 6, stk. 4", "3", 1⟩, ⟨"§ 6, stk. 4", "3", 2⟩, ⟨"§ 6, stk. 4", "4", 1⟩, ⟨"§ 6, stk. 4", "4", 2⟩, ⟨"§ 6, stk. 4", "4", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20180069230

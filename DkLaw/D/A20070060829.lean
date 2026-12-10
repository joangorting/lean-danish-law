import DkLaw.Basic

namespace DkLaw.D.A20070060829
open DkLaw

def law : Law :=
  ⟨"A20070060829", "/eli/lta/2007/608", "LBKH",
   "Bekendtgørelse af lov om udnævnelse af biskopper og om stiftsbåndsløsning", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 2", "6", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 2", "5", 0⟩, ⟨"§ 10, stk. 2", "3", 0⟩, ⟨"§ 10, stk. 2", "3 a", 0⟩, ⟨"§ 10, stk. 2", "23", 0⟩, ⟨"§ 10, stk. 2", "2", 0⟩, ⟨"§ 10, stk. 3", "2", 1⟩, ⟨"§ 10, stk. 3", "1", 0⟩, ⟨"§ 10, stk. 3", "3", 0⟩, ⟨"§ 10, stk. 3", "4", 0⟩, ⟨"§ 10, stk. 4", "3", 0⟩, ⟨"§ 10, stk. 4", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 10, stk. 2", "§ 3 a", "missing_para"⟩, ⟨"§ 10, stk. 2", "§ 23", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20070060829

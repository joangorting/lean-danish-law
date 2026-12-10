import DkLaw.Basic

namespace DkLaw.D.B20070150005
open DkLaw

def law : Law :=
  ⟨"B20070150005", "/eli/lta/2007/1500", "BEKH",
   "Bekendtgørelse for Grønland om kontributionsprincippet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 6, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "6", 2⟩, ⟨"§ 2, stk. 2", "7", 1⟩, ⟨"§ 2, stk. 3", "83", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 2, stk. 6", "3", 0⟩, ⟨"§ 2, stk. 6", "5", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "2", 3⟩, ⟨"§ 4, stk. 4", "83", 2⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 6", "7", 0⟩, ⟨"§ 4, stk. 6", "4", 2⟩, ⟨"§ 4, stk. 6", "4", 3⟩, ⟨"§ 4, stk. 7", "4", 2⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "3", 0⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 2", "6", 2⟩, ⟨"§ 7, stk. 2", "5", 4⟩, ⟨"§ 8", "2", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 3", "§ 83", "missing_para"⟩, ⟨"§ 4, stk. 4", "§ 83", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070150005

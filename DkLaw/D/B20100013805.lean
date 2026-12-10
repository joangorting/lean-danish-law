import DkLaw.Basic

namespace DkLaw.D.B20100013805
open DkLaw

def law : Law :=
  ⟨"B20100013805", "/eli/lta/2010/138", "BEKH",
   "Bekendtgørelse om adgang til og vilkår for færdsel i visse dele af Grønland", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "5", 0⟩, ⟨"§ 1", "14", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 3", "1", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "16", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "15", 0⟩, ⟨"§ 16, stk. 3", "15", 0⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 16, stk. 5", "15", 0⟩, ⟨"§ 16, stk. 5", "16", 1⟩, ⟨"§ 16, stk. 5", "16", 2⟩, ⟨"§ 17, stk. 1", "16", 2⟩, ⟨"§ 17, stk. 1", "16", 3⟩, ⟨"§ 17, stk. 1", "16", 4⟩, ⟨"§ 17, stk. 2", "16", 5⟩, ⟨"§ 19", "1", 0⟩, ⟨"§ 19", "15", 0⟩, ⟨"§ 19", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100013805

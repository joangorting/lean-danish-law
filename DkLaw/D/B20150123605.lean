import DkLaw.Basic

namespace DkLaw.D.B20150123605
open DkLaw

def law : Law :=
  ⟨"B20150123605", "/eli/lta/2015/1236", "BEKH",
   "Bekendtgørelse om donordyr og ind- og udførsel af avlsmateriale", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 19, stk. 1", "3", 1⟩, ⟨"§ 19, stk. 1", "5", 0⟩, ⟨"§ 19, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 1", "9", 1⟩, ⟨"§ 19, stk. 1", "9", 4⟩, ⟨"§ 19, stk. 1", "9", 5⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 19, stk. 1", "14", 0⟩, ⟨"§ 19, stk. 1", "15", 1⟩, ⟨"§ 19, stk. 1", "15", 3⟩, ⟨"§ 19, stk. 1", "17", 0⟩, ⟨"§ 19, stk. 1", "18", 1⟩, ⟨"§ 19, stk. 1", "18", 3⟩, ⟨"§ 19, stk. 1", "18", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150123605

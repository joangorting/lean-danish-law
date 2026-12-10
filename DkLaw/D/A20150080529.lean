import DkLaw.Basic

namespace DkLaw.D.A20150080529
open DkLaw

def law : Law :=
  ⟨"A20150080529", "/eli/lta/2015/805", "LBKH",
   "Bekendtgørelse af lov for Grønland om børns retsstilling", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "23 a" ⟨"active", 5, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 3, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "6", 0⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 1", "12", 0⟩, ⟨"§ 7, stk. 1", "10", 2⟩, ⟨"§ 7, stk. 2", "20", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12", "18", 2⟩, ⟨"§ 13, stk. 1", "19", 0⟩, ⟨"§ 18, stk. 1", "19", 3⟩, ⟨"§ 19, stk. 2", "14", 2⟩, ⟨"§ 19, stk. 2", "14", 4⟩, ⟨"§ 19, stk. 2", "16", 0⟩, ⟨"§ 19, stk. 2", "17", 2⟩, ⟨"§ 19, stk. 2", "17", 3⟩, ⟨"§ 19, stk. 2", "17", 4⟩, ⟨"§ 19, stk. 2", "18", 2⟩, ⟨"§ 20, stk. 3", "16", 2⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 4", "19", 3⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 22, stk. 2", "21", 2⟩, ⟨"§ 23", "21", 0⟩, ⟨"§ 23", "22", 0⟩, ⟨"§ 23 a, stk. 1", "26", 0⟩, ⟨"§ 23 a, stk. 2", "23 a", 1⟩, ⟨"§ 23 a, stk. 4", "23 a", 1⟩, ⟨"§ 23 a, stk. 5", "23 a", 1⟩, ⟨"§ 24", "8", 0⟩, ⟨"§ 24", "10", 1⟩, ⟨"§ 26, stk. 2", "5", 0⟩, ⟨"§ 26, stk. 2", "22", 0⟩, ⟨"§ 26, stk. 2", "23", 0⟩, ⟨"§ 26, stk. 3", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150080529

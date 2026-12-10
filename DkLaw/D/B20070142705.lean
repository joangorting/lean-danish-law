import DkLaw.Basic

namespace DkLaw.D.B20070142705
open DkLaw

def law : Law :=
  ⟨"B20070142705", "/eli/lta/2007/1427", "BEKH",
   "Bekendtgørelse om advokatselskaber", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "3", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 12, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 2", "14", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 14", "17", 1⟩, ⟨"§ 15, stk. 2", "14", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17, stk. 1", "15", 2⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18, stk. 1", "15", 2⟩, ⟨"§ 18, stk. 1", "14", 0⟩, ⟨"§ 18, stk. 2", "7", 1⟩, ⟨"§ 18, stk. 2", "15", 2⟩, ⟨"§ 18, stk. 2", "15", 3⟩, ⟨"§ 18, stk. 2", "17", 1⟩, ⟨"§ 19", "15", 2⟩, ⟨"§ 23, stk. 1", "3", 0⟩, ⟨"§ 23, stk. 1", "10", 0⟩, ⟨"§ 23, stk. 1", "12", 0⟩, ⟨"§ 23, stk. 1", "18", 0⟩, ⟨"§ 23, stk. 1", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070142705

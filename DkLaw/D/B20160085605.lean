import DkLaw.Basic

namespace DkLaw.D.B20160085605
open DkLaw

def law : Law :=
  ⟨"B20160085605", "/eli/lta/2016/856", "BEKH",
   "Bekendtgørelse om fredning og vildtreservat på Harboøre Tange m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 5, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 7", "3", 1⟩, ⟨"§ 10, stk. 2", "3", 2⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 22, stk. 1", "3", 0⟩, ⟨"§ 22, stk. 1", "4", 0⟩, ⟨"§ 22, stk. 1", "6", 0⟩, ⟨"§ 22, stk. 1", "19", 0⟩, ⟨"§ 22, stk. 2", "3", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "3", 0⟩, ⟨"§ 22, stk. 4", "4", 0⟩, ⟨"§ 22, stk. 4", "6", 0⟩, ⟨"§ 22, stk. 4", "8", 0⟩, ⟨"§ 22, stk. 5", "3", 0⟩, ⟨"§ 22, stk. 5", "4", 0⟩, ⟨"§ 22, stk. 5", "6", 0⟩, ⟨"§ 22, stk. 5", "8", 0⟩, ⟨"§ 22, stk. 5", "15", 0⟩, ⟨"§ 22, stk. 5", "16", 0⟩, ⟨"§ 23, stk. 1", "3", 0⟩, ⟨"§ 23, stk. 1", "4", 0⟩, ⟨"§ 23, stk. 1", "6", 0⟩, ⟨"§ 23, stk. 1", "19", 0⟩, ⟨"§ 23, stk. 1", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160085605

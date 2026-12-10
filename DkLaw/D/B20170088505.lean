import DkLaw.Basic

namespace DkLaw.D.B20170088505
open DkLaw

def law : Law :=
  ⟨"B20170088505", "/eli/lta/2017/885", "BEKH",
   "Bekendtgørelse om tilskud til læhegn og småbeplantninger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 5, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf))) "21" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 6, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 2", "13", 0⟩, ⟨"§ 15, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16", "2", 0⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 1", "1", 2⟩, ⟨"§ 18, stk. 5", "12", 0⟩, ⟨"§ 19, stk. 1", "4", 1⟩, ⟨"§ 19, stk. 1", "4", 2⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 22", "5", 0⟩, ⟨"§ 23, stk. 1", "21", 0⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 24, stk. 5", "24", 2⟩, ⟨"§ 24, stk. 6", "24", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170088505

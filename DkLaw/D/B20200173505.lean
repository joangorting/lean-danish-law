import DkLaw.Basic

namespace DkLaw.D.B20200173505
open DkLaw

def law : Law :=
  ⟨"B20200173505", "/eli/lta/2020/1735", "BEKH",
   "Bekendtgørelse om markedsovervågning af droneområdet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 2", "5", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 9", "7", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 1", "4", 1⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "4", 2⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 1", "7", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200173505

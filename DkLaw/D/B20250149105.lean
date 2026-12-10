import DkLaw.Basic

namespace DkLaw.D.B20250149105
open DkLaw

def law : Law :=
  ⟨"B20250149105", "/eli/lta/2025/1491", "BEKH",
   "Bekendtgørelse om køretøjer i forsøg med modulvogntog", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 7, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "14", 0⟩, ⟨"§ 3", "17", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 8, stk. 1", "17", 0⟩, ⟨"§ 19", "3", 0⟩, ⟨"§ 19", "5", 0⟩, ⟨"§ 19", "7", 1⟩, ⟨"§ 19", "7", 2⟩, ⟨"§ 19", "7", 3⟩, ⟨"§ 19", "7", 4⟩, ⟨"§ 19", "7", 5⟩, ⟨"§ 19", "7", 6⟩, ⟨"§ 19", "8", 0⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 20, stk. 3", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250149105

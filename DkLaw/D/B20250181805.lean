import DkLaw.Basic

namespace DkLaw.D.B20250181805
open DkLaw

def law : Law :=
  ⟨"B20250181805", "/eli/lta/2025/1818", "BEKH",
   "Bekendtgørelse om postbefordring og postvirksomheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 4", "2", 2⟩, ⟨"§ 3, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 6", "3", 3⟩, ⟨"§ 8, stk. 1", "12", 0⟩, ⟨"§ 8, stk. 5", "8", 4⟩, ⟨"§ 16, stk. 1", "3", 3⟩, ⟨"§ 18, stk. 2", "2", 4⟩, ⟨"§ 18, stk. 3", "3", 3⟩, ⟨"§ 22", "1", 0⟩, ⟨"§ 22", "4", 0⟩, ⟨"§ 22", "5", 0⟩, ⟨"§ 22", "6", 0⟩, ⟨"§ 22", "7", 0⟩, ⟨"§ 22", "8", 0⟩, ⟨"§ 22", "9", 0⟩, ⟨"§ 22", "11", 0⟩, ⟨"§ 22", "12", 0⟩, ⟨"§ 22", "13", 0⟩, ⟨"§ 22", "14", 0⟩, ⟨"§ 22", "15", 0⟩, ⟨"§ 22", "16", 0⟩, ⟨"§ 22", "17", 0⟩, ⟨"§ 22", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250181805

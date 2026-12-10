import DkLaw.Basic

namespace DkLaw.D.B20240127805
open DkLaw

def law : Law :=
  ⟨"B20240127805", "/eli/lta/2024/1278", "BEKH",
   "Bekendtgørelse om realkreditinstitutters udlån mod midlertidig garanti m.v.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 5, []⟩ .leaf)) "20" ⟨"active", 5, []⟩ (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf))) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "6", 2⟩, ⟨"§ 2, stk. 4", "10", 1⟩, ⟨"§ 2, stk. 4", "10", 2⟩, ⟨"§ 3", "2", 3⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 7, stk. 1", "2", 5⟩, ⟨"§ 7, stk. 2", "2", 5⟩, ⟨"§ 7, stk. 3", "2", 5⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 5", "9", 2⟩, ⟨"§ 12, stk. 1", "10", 2⟩, ⟨"§ 13, stk. 4", "20", 1⟩, ⟨"§ 13, stk. 4", "20", 2⟩, ⟨"§ 14, stk. 1", "13", 3⟩, ⟨"§ 14, stk. 1", "13", 5⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 2", "17", 0⟩, ⟨"§ 19", "14", 0⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 2⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 20, stk. 5", "13", 5⟩, ⟨"§ 22, stk. 1", "20", 2⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 2", "27", 0⟩, ⟨"§ 29", "24", 0⟩, ⟨"§ 32, stk. 1", "2", 0⟩, ⟨"§ 32, stk. 1", "5", 0⟩, ⟨"§ 32, stk. 1", "7", 0⟩, ⟨"§ 32, stk. 1", "15", 0⟩, ⟨"§ 32, stk. 1", "17", 0⟩, ⟨"§ 32, stk. 1", "25", 0⟩, ⟨"§ 32, stk. 1", "27", 0⟩, ⟨"§ 32, stk. 1", "31", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240127805

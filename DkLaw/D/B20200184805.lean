import DkLaw.Basic

namespace DkLaw.D.B20200184805
open DkLaw

def law : Law :=
  ⟨"B20200184805", "/eli/lta/2020/1848", "BEKH",
   "Bekendtgørelse om anvendelse af lods", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "3", 0⟩, ⟨"§ 3, stk. 4", "4", 0⟩, ⟨"§ 3, stk. 4", "15", 0⟩, ⟨"§ 16, stk. 2", "18", 0⟩, ⟨"§ 19, stk. 1", "3", 1⟩, ⟨"§ 19, stk. 1", "3", 2⟩, ⟨"§ 19, stk. 1", "3", 4⟩, ⟨"§ 19, stk. 1", "4", 1⟩, ⟨"§ 19, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 1", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200184805

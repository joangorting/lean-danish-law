import DkLaw.Basic

namespace DkLaw.D.B20240081305
open DkLaw

def law : Law :=
  ⟨"B20240081305", "/eli/lta/2024/813", "BEKH",
   "Bekendtgørelse om administration af ordning om visse medietjenesteudbyderes bidrag til fremme af dansk kultur", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 7, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 3", "4", 3⟩, ⟨"§ 7, stk. 1", "4", 3⟩, ⟨"§ 7, stk. 1", "5", 3⟩, ⟨"§ 7, stk. 2", "4", 3⟩, ⟨"§ 7, stk. 2", "5", 3⟩, ⟨"§ 13, stk. 1", "3", 3⟩, ⟨"§ 13, stk. 1", "4", 1⟩, ⟨"§ 13, stk. 1", "5", 1⟩, ⟨"§ 13, stk. 1", "6", 4⟩, ⟨"§ 13, stk. 1", "11", 3⟩, ⟨"§ 14, stk. 2", "5", 0⟩, ⟨"§ 14, stk. 2", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240081305

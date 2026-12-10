import DkLaw.Basic

namespace DkLaw.D.B20240040105
open DkLaw

def law : Law :=
  ⟨"B20240040105", "/eli/lta/2024/401", "BEKH",
   "Bekendtgørelse om forsøg med landbaseret lodsning", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 1", "7", 2⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 13", "8", 0⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 15", "8", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17", "7", 2⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 1", "7", 1⟩, ⟨"§ 18, stk. 1", "11", 0⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 1", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240040105

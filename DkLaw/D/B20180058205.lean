import DkLaw.Basic

namespace DkLaw.D.B20180058205
open DkLaw

def law : Law :=
  ⟨"B20180058205", "/eli/lta/2018/582", "BEKH",
   "Bekendtgørelse om anvendelse af måleinstrumenter til måling af forbrug af vand, gas, el eller varme", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 7, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "19", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 1", "11", 3⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 7", "1", 1⟩, ⟨"§ 12, stk. 1", "1", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17", "14", 1⟩, ⟨"§ 18, stk. 1", "3", 0⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "11", 1⟩, ⟨"§ 18, stk. 1", "11", 2⟩, ⟨"§ 18, stk. 1", "11", 6⟩, ⟨"§ 18, stk. 1", "11", 7⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 1", "14", 1⟩, ⟨"§ 18, stk. 1", "14", 3⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 1", "16", 2⟩, ⟨"§ 19, stk. 3", "11", 0⟩, ⟨"§ 19, stk. 3", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180058205

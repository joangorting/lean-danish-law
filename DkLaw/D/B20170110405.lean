import DkLaw.Basic

namespace DkLaw.D.B20170110405
open DkLaw

def law : Law :=
  ⟨"B20170110405", "/eli/lta/2017/1104", "BEKH",
   "Bekendtgørelse om fribefordring af skoleelever m.fl.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 2", "1", 1⟩, ⟨"§ 2", "1", 2⟩, ⟨"§ 2", "1", 3⟩, ⟨"§ 2", "1", 4⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "8", 1⟩, ⟨"§ 10", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170110405

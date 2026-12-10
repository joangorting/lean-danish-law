import DkLaw.Basic

namespace DkLaw.D.B20150173505
open DkLaw

def law : Law :=
  ⟨"B20150173505", "/eli/lta/2015/1735", "BEKH",
   "Bekendtgørelse om miljøgodkendelse af hurtigfærgeruter", "Hurtigfærgebekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 5", "5", 0⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 5, stk. 1", "4", 4⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 5", "7", 0⟩, ⟨"§ 5, stk. 5", "5", 1⟩, ⟨"§ 6, stk. 1", "4", 4⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 7, stk. 3", "4", 4⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150173505

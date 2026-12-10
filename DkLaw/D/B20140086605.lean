import DkLaw.Basic

namespace DkLaw.D.B20140086605
open DkLaw

def law : Law :=
  ⟨"B20140086605", "/eli/lta/2014/866", "BEKH",
   "Bekendtgørelse om støtte til ommærkede almene ungdomsboliger", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "2", 3⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 3, stk. 5", "3", 4⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "1", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 7", "6", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140086605

import DkLaw.Basic

namespace DkLaw.D.B20170136005
open DkLaw

def law : Law :=
  ⟨"B20170136005", "/eli/lta/2017/1360", "BEKH",
   "Bekendtgørelse om e-pengeinstitutters og betalingsinstitutters sikring af brugermidler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 2", "7", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 3, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 2", "5", 0⟩, ⟨"§ 3, stk. 2", "7", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 1", "2", 2⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "2", 3⟩, ⟨"§ 8, stk. 1", "3", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 1", "4", 3⟩, ⟨"§ 9, stk. 1", "5", 3⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170136005

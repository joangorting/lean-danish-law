import DkLaw.Basic

namespace DkLaw.D.B20140140205
open DkLaw

def law : Law :=
  ⟨"B20140140205", "/eli/lta/2014/1402", "BEKH",
   "Bekendtgørelse om dokumentation for VE-affald fremkommet ved sortering", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7 a", 2⟩, ⟨"§ 2, stk. 1", "7 a", 2⟩, ⟨"§ 2, stk. 3", "7 a", 2⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 1", "7 a", 2⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "3", 2⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 7 a", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 7 a", "missing_para"⟩, ⟨"§ 2, stk. 3", "§ 7 a", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 7 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140140205

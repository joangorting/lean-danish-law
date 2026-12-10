import DkLaw.Basic

namespace DkLaw.D.B20140064305
open DkLaw

def law : Law :=
  ⟨"B20140064305", "/eli/lta/2014/643", "BEKH",
   "Bekendtgørelse om installation og afprøvning af brandslukningsanlæg med blandede atmosfæriske luftarter i motorrum i skibe", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 14, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 10, []⟩ .leaf) "6" ⟨"active", 8, []⟩ .leaf) "7" ⟨"active", 10, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "3", 8⟩, ⟨"§ 5, stk. 1", "3", 11⟩, ⟨"§ 5, stk. 1", "3", 12⟩, ⟨"§ 7, stk. 9", "4", 3⟩, ⟨"§ 10, stk. 2", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140064305

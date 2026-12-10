import DkLaw.Basic

namespace DkLaw.D.B20160032505
open DkLaw

def law : Law :=
  ⟨"B20160032505", "/eli/lta/2016/325", "BEKH",
   "Bekendtgørelse om forvaltning af Danmarks Grundforskningsfonds midler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 10, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 1⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "6", 0⟩, ⟨"§ 2, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 2, stk. 3", "3", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "2", 3⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "2", 3⟩, ⟨"§ 3, stk. 5", "3", 1⟩, ⟨"§ 3, stk. 6", "2", 3⟩, ⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 3, stk. 7", "3", 1⟩, ⟨"§ 3, stk. 7", "3", 3⟩, ⟨"§ 3, stk. 8", "2", 3⟩, ⟨"§ 3, stk. 8", "3", 1⟩, ⟨"§ 3, stk. 9", "3", 1⟩, ⟨"§ 4", "3", 1⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 6", "2", 2⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 1", "1", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160032505

import DkLaw.Basic

namespace DkLaw.D.B20160092505
open DkLaw

def law : Law :=
  ⟨"B20160092505", "/eli/lta/2016/925", "BEKH",
   "Bekendtgørelse om færdsel m.v. på Farum Sø", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 8, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "5", 1⟩, ⟨"§ 11, stk. 1", "5", 3⟩, ⟨"§ 11, stk. 1", "5", 4⟩, ⟨"§ 11, stk. 1", "5", 5⟩, ⟨"§ 11, stk. 1", "5", 6⟩, ⟨"§ 11, stk. 1", "5", 7⟩, ⟨"§ 11, stk. 1", "5", 8⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160092505

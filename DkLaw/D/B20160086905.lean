import DkLaw.Basic

namespace DkLaw.D.B20160086905
open DkLaw

def law : Law :=
  ⟨"B20160086905", "/eli/lta/2016/869", "BEKH",
   "Bekendtgørelse om hegning i de ydre koge i Tøndermarsken", "",
   (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 5⟩, ⟨"§ 3, stk. 2", "1", 6⟩, ⟨"§ 4, stk. 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160086905

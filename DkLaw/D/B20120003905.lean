import DkLaw.Basic

namespace DkLaw.D.B20120003905
open DkLaw

def law : Law :=
  ⟨"B20120003905", "/eli/lta/2012/39", "BEKH",
   "Bekendtgørelse om vurdering af nedsat funktionsevne som grundlag for tildeling af handicapkompenserende ydelser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 9, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "4", 7⟩, ⟨"§ 2, stk. 2", "4", 8⟩, ⟨"§ 4, stk. 7", "2", 2⟩, ⟨"§ 4, stk. 8", "4", 6⟩, ⟨"§ 4, stk. 8", "4", 7⟩, ⟨"§ 4, stk. 9", "4", 2⟩, ⟨"§ 4, stk. 9", "4", 3⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 6", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120003905

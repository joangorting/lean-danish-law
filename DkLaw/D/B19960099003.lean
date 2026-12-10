import DkLaw.Basic

namespace DkLaw.D.B19960099003
open DkLaw

def law : Law :=
  ⟨"B19960099003", "/eli/lta/1996/990", "ANDH",
   "Anordning om udmøntning af erindringsmønter i anledning af Dronningens 25-års regeringsjubilæum", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960099003

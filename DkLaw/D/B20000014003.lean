import DkLaw.Basic

namespace DkLaw.D.B20000014003
open DkLaw

def law : Law :=
  ⟨"B20000014003", "/eli/lta/2000/140", "ANDH",
   "Anordning om udmøntning af erindringsmønter i anledning af Dronningens 60-års fødselsdag", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 2", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20000014003

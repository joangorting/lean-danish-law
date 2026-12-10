import DkLaw.Basic

namespace DkLaw.D.B20140134205
open DkLaw

def law : Law :=
  ⟨"B20140134205", "/eli/lta/2014/1342", "BEKH",
   "Bekendtgørelse om lodspåsætning, -afsætning og -afløsning", "",
   (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 1⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140134205

import DkLaw.Basic

namespace DkLaw.D.B20100145905
open DkLaw

def law : Law :=
  ⟨"B20100145905", "/eli/lta/2010/1459", "BEKH",
   "Bekendtgørelse om Meddelelser fra Søfartsstyrelsen E, Teknisk forskrift om fiskeskibes bygning og udstyr m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 5, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 6, stk. 2", "5", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100145905

import DkLaw.Basic

namespace DkLaw.D.B20100146005
open DkLaw

def law : Law :=
  ⟨"B20100146005", "/eli/lta/2010/1460", "BEKH",
   "Bekendtgørelse om Meddelelser fra Søfartsstyrelsen F, teknisk forskrift om mindre erhvervsfartøjers bygning og udstyr m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node .leaf "8" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 2", "6", 2⟩, ⟨"§ 7, stk. 2", "6", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100146005

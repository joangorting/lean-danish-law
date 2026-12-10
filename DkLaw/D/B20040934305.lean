import DkLaw.Basic

namespace DkLaw.D.B20040934305
open DkLaw

def law : Law :=
  ⟨"B20040934305", "/eli/retsinfo/2004/9343", "BEKH",
   "Teknisk forskrift om administration af Europa-Parlamentets og Rådets Forordning om bedre sikring af skibe og havnefaciliteter", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040934305

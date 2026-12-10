import DkLaw.Basic

namespace DkLaw.D.B19990033405
open DkLaw

def law : Law :=
  ⟨"B19990033405", "/eli/lta/1999/334", "BEKH",
   "Bekendtgørelse om udsætning af krebs i ferske vande", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19990033405

import DkLaw.Basic

namespace DkLaw.D.B19980086505
open DkLaw

def law : Law :=
  ⟨"B19980086505", "/eli/lta/1998/865", "BEKH",
   "Bekendtgørelse om fradrag for udgifter til benyttelse af Storebæltsforbindelsen for indkomstårene 1998 -2002.", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19980086505

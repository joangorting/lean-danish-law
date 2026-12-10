import DkLaw.Basic

namespace DkLaw.D.B19390029703
open DkLaw

def law : Law :=
  ⟨"B19390029703", "/eli/lta/1939/297", "ANDH",
   "Anordning om Forbud mod krigsførende Magters krigsfartøjers Adgang til visse danske havne og andet danske territorialt Farvand.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19390029703

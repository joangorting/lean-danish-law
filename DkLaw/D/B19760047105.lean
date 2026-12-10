import DkLaw.Basic

namespace DkLaw.D.B19760047105
open DkLaw

def law : Law :=
  ⟨"B19760047105", "/eli/lta/1976/471", "BEKH",
   "Bekendtgørelse om myndighed til at anvende disciplinarmidler over for værnepligtige i civilforsvaret", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 1⟩, ⟨"§ 4", "1", 1⟩, ⟨"§ 4", "2", 0⟩, ⟨"§ 4", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19760047105

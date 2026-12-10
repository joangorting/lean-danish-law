import DkLaw.Basic

namespace DkLaw.D.B19930104105
open DkLaw

def law : Law :=
  ⟨"B19930104105", "/eli/lta/1993/1041", "BEKH",
   "Bekendtgørelse om henlæggelse af visse beføjelser til Erhvervsfremme Styrelsen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19930104105

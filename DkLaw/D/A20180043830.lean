import DkLaw.Basic

namespace DkLaw.D.A20180043830
open DkLaw

def law : Law :=
  ⟨"A20180043830", "/eli/lta/2018/438", "LOVH",
   "Lov om Erhvervsstyrelsens behandling af data", "",
   (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20180043830

import DkLaw.Basic

namespace DkLaw.D.B20040063105
open DkLaw

def law : Law :=
  ⟨"B20040063105", "/eli/lta/2004/631", "BEKH",
   "Bekendtgørelse om opdeling af ejendomme med mere end 80% erhvervsareal i ejerlejligheder", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "10", 1⟩, ⟨"§ 2", "2", 1⟩, ⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 10", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20040063105

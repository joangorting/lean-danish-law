import DkLaw.Basic

namespace DkLaw.D.B20180150605
open DkLaw

def law : Law :=
  ⟨"B20180150605", "/eli/lta/2018/1506", "BEKH",
   "Bekendtgørelse om bevaring og kassation af de kongelige bygningsinspektørers arkivalier", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180150605

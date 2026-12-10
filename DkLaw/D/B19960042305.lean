import DkLaw.Basic

namespace DkLaw.D.B19960042305
open DkLaw

def law : Law :=
  ⟨"B19960042305", "/eli/lta/1996/423", "BEKH",
   "Bekendtgørelse om ændring af bilag 1 til lov om Den Europæiske Menneskerettighedskonvention", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19960042305

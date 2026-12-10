import DkLaw.Basic

namespace DkLaw.D.B20110092405
open DkLaw

def law : Law :=
  ⟨"B20110092405", "/eli/lta/2011/924", "BEKH",
   "Bekendtgørelse om skibsmeldesystemet SOUNDREP og om melding ved passage af Drogden gravede rende for skibe hvis højde overstiger 35 meter", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110092405

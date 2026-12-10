import DkLaw.Basic

namespace DkLaw.D.B20150162805
open DkLaw

def law : Law :=
  ⟨"B20150162805", "/eli/lta/2015/1628", "BEKH",
   "Bekendtgørelse om ændringer af landets inddeling i kommuner og regioner og om ændringer af forpligtende kommunale samarbejder", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150162805

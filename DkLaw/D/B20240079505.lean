import DkLaw.Basic

namespace DkLaw.D.B20240079505
open DkLaw

def law : Law :=
  ⟨"B20240079505", "/eli/lta/2024/795", "BEKH",
   "Bekendtgørelse for Færøerne om National Enhed for Særlig Kriminalitets kompetenceområde og det operative samarbejdes behandling af andre kriminalitetsområder end hvidvask og terrorfinansiering", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240079505

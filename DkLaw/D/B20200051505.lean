import DkLaw.Basic

namespace DkLaw.D.B20200051505
open DkLaw

def law : Law :=
  ⟨"B20200051505", "/eli/lta/2020/515", "BEKH",
   "Bekendtgørelse om krav til ansøgning om tilladelse til udførelse af kystbeskyttelsesforanstaltninger", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200051505

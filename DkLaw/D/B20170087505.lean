import DkLaw.Basic

namespace DkLaw.D.B20170087505
open DkLaw

def law : Law :=
  ⟨"B20170087505", "/eli/lta/2017/875", "BEKH",
   "Bekendtgørelse om tilbageførsel af aktivitetsbestemt medfinansiering af sundhedsvæsenet ud over regionalt indtægtsloft til kommunerne for 2016", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 3, stk. 1", "2", 4⟩, ⟨"§ 3, stk. 2", "2", 4⟩, ⟨"§ 3, stk. 3", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170087505

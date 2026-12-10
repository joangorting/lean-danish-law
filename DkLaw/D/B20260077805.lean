import DkLaw.Basic

namespace DkLaw.D.B20260077805
open DkLaw

def law : Law :=
  ⟨"B20260077805", "/eli/lta/2026/778", "BEKH",
   "Bekendtgørelse om afskæring af sanktionerede personer fra at udøve kontrol med danske virksomheder m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 3", "4", 3⟩, ⟨"§ 3, stk. 3", "4", 4⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260077805

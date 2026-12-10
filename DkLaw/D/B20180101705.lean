import DkLaw.Basic

namespace DkLaw.D.B20180101705
open DkLaw

def law : Law :=
  ⟨"B20180101705", "/eli/lta/2018/1017", "BEKH",
   "Bekendtgørelse om landsplandirektiv for overførsel af kystnære sommerhusområder til byzone i Fanø, Stevns, Vordingborg og Aarhus kommuner", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 3", "6", 0⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 6", "3", 0⟩, ⟨"§ 6", "2", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180101705

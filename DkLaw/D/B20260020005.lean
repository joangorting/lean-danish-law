import DkLaw.Basic

namespace DkLaw.D.B20260020005
open DkLaw

def law : Law :=
  ⟨"B20260020005", "/eli/lta/2026/200", "BEKH",
   "Bekendtgørelse om erstatning og godtgørelse til indsatte i institutioner under Danmarks Fængsler og til dømte og prøveløsladte under udførelse af samfundstjeneste for følger af ulykkestilfælde m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "1", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10", "6", 0⟩, ⟨"§ 10", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260020005

import DkLaw.Basic

namespace DkLaw.D.B20260121205
open DkLaw

def law : Law :=
  ⟨"B20260121205", "/eli/lta/2026/1212", "BEKH",
   "Bekendtgørelse om gebyr til finansiering af tilsyn med ejendomsmæglere og ejendomsmæglervirksomheder i henhold til hvidvaskloven", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 6", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260121205

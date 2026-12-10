import DkLaw.Basic

namespace DkLaw.D.B20220101805
open DkLaw

def law : Law :=
  ⟨"B20220101805", "/eli/lta/2022/1018", "BEKH",
   "Bekendtgørelse om behandlingen af sager om prøveudskrivning af forvaringsdømte (prøveudskrivningsbekendtgørelsen)", "Prøveudskrivningsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5", "2", 0⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 9", "78", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9", "§ 78", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220101805

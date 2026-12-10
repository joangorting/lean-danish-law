import DkLaw.Basic

namespace DkLaw.D.B20250044305
open DkLaw

def law : Law :=
  ⟨"B20250044305", "/eli/lta/2025/443", "BEKH",
   "Bekendtgørelse om klageberettigelse for visse afgørelser efter lov om beskyttelse af havmiljøet og regler udstedt efter loven", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "26", 0⟩, ⟨"§ 1", "34 a", 3⟩, ⟨"§ 2", "26", 0⟩, ⟨"§ 3", "34 a", 3⟩, ⟨"§ 5", "19 b", 3⟩, ⟨"§ 6", "30", 1⟩, ⟨"§ 7", "33", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 26", "missing_para"⟩, ⟨"§ 1", "§ 34 a", "missing_para"⟩, ⟨"§ 2", "§ 26", "missing_para"⟩, ⟨"§ 3", "§ 34 a", "missing_para"⟩, ⟨"§ 5", "§ 19 b", "missing_para"⟩, ⟨"§ 6", "§ 30", "missing_para"⟩, ⟨"§ 7", "§ 33", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250044305

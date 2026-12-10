import DkLaw.Basic

namespace DkLaw.D.B20250152305
open DkLaw

def law : Law :=
  ⟨"B20250152305", "/eli/lta/2025/1523", "BEKH",
   "Bekendtgørelse om privatpersoners indførsel af lægemidler til mennesker og dyr", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 2", "11", 0⟩, ⟨"§ 10", "3", 2⟩, ⟨"§ 10", "5", 2⟩, ⟨"§ 10", "7", 1⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 11", "3", 2⟩, ⟨"§ 11", "4", 2⟩, ⟨"§ 11", "5", 2⟩, ⟨"§ 11", "6", 2⟩, ⟨"§ 11", "7", 1⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 11", "9", 0⟩, ⟨"§ 12", "2", 0⟩, ⟨"§ 12", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250152305

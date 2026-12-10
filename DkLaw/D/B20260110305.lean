import DkLaw.Basic

namespace DkLaw.D.B20260110305
open DkLaw

def law : Law :=
  ⟨"B20260110305", "/eli/lta/2026/1103", "BEKH",
   "Bekendtgørelse om delegation af udpegningskompetence vedrørende nævn i Nævnenes Hus", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "47", 2⟩, ⟨"§ 1", "47", 3⟩, ⟨"§ 2", "64", 1⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 8", "2", 1⟩, ⟨"§ 12", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1", "§ 47", "missing_para"⟩, ⟨"§ 1", "§ 47", "missing_para"⟩, ⟨"§ 2", "§ 64", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260110305

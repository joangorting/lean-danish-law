import DkLaw.Basic

namespace DkLaw.D.B20260036705
open DkLaw

def law : Law :=
  ⟨"B20260036705", "/eli/lta/2026/367", "BEKH",
   "Bekendtgørelse om Erhvervsstyrelsens anvendelse af administrative bødeforelæg på området for tobak, nikotin og alkohol", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 2", "3", 1⟩, ⟨"§ 2", "3 a", 1⟩, ⟨"§ 2", "20", 2⟩, ⟨"§ 2", "22 a", 1⟩, ⟨"§ 2", "23", 1⟩, ⟨"§ 2", "24", 1⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "5", 1⟩, ⟨"§ 3", "5 a", 1⟩, ⟨"§ 3", "5 b", 1⟩, ⟨"§ 3", "9 a", 2⟩, ⟨"§ 3", "13", 1⟩, ⟨"§ 3", "15", 3⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 4", "2 a", 3⟩, ⟨"§ 4", "2 a", 5⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2", "§ 3 a", "missing_para"⟩, ⟨"§ 2", "§ 20", "missing_para"⟩, ⟨"§ 2", "§ 22 a", "missing_para"⟩, ⟨"§ 2", "§ 23", "missing_para"⟩, ⟨"§ 2", "§ 24", "missing_para"⟩, ⟨"§ 3", "§ 5 a", "missing_para"⟩, ⟨"§ 3", "§ 5 b", "missing_para"⟩, ⟨"§ 3", "§ 9 a", "missing_para"⟩, ⟨"§ 3", "§ 13", "missing_para"⟩, ⟨"§ 3", "§ 15", "missing_para"⟩, ⟨"§ 4", "§ 2 a", "missing_para"⟩, ⟨"§ 4", "§ 2 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260036705

import DkLaw.Basic

namespace DkLaw.D.B20250100205
open DkLaw

def law : Law :=
  ⟨"B20250100205", "/eli/lta/2025/1002", "BEKH",
   "Bekendtgørelse for Grønland om betaling for grænsekontrol ved indførsel af fiskevarer og levende muslinger m.m. samt biprodukter heraf og produkter fremstillet af disse biprodukter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "3", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 8", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250100205

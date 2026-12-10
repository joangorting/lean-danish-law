import DkLaw.Basic

namespace DkLaw.D.B20250084205
open DkLaw

def law : Law :=
  ⟨"B20250084205", "/eli/lta/2025/842", "BEKH",
   "Bekendtgørelse om betingelser for Tempo 40-kørsel for vogntog bestående af en traktor eller et motorredskab, som er registreret i Køretøjsregistret og tilkoblet et påhængskøretøj", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "7", 0⟩, ⟨"§ 2, stk. 1", "4", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7, stk. 3", "3", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250084205

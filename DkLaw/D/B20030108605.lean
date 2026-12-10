import DkLaw.Basic

namespace DkLaw.D.B20030108605
open DkLaw

def law : Law :=
  ⟨"B20030108605", "/eli/lta/2003/1086", "BEKH",
   "Bekendtgørelse om undersøgelse og rapportering af begivenheder under anvendelse af militære luftfartøjer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 2", "4", 0⟩, ⟨"§ 2", "5", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 10", "8", 1⟩, ⟨"§ 10", "8", 2⟩, ⟨"§ 10", "9", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20030108605

import DkLaw.Basic

namespace DkLaw.D.B20230092605
open DkLaw

def law : Law :=
  ⟨"B20230092605", "/eli/lta/2023/926", "BEKH",
   "Bekendtgørelse for Færøerne om anbringelse og overførsel af personer, som skal udstå fængselsstraf eller forvaring (anbringelses- og overførselsbekendtgørelsen)", "Anbringelses- og overførselsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5", "9", 1⟩, ⟨"§ 5", "9", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 2", "9", 1⟩, ⟨"§ 8, stk. 2", "9", 3⟩, ⟨"§ 8, stk. 3", "4", 1⟩, ⟨"§ 8, stk. 3", "4", 2⟩, ⟨"§ 8, stk. 4", "4", 1⟩, ⟨"§ 8, stk. 4", "4", 2⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230092605

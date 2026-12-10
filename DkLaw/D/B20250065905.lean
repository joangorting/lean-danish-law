import DkLaw.Basic

namespace DkLaw.D.B20250065905
open DkLaw

def law : Law :=
  ⟨"B20250065905", "/eli/lta/2025/659", "BEKH",
   "Bekendtgørelse om adgangskursus og adgangseksamen til visse videregående uddannelser", "Adgangskursusbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 9, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "9", 2⟩, ⟨"§ 1, stk. 2", "9", 3⟩, ⟨"§ 1, stk. 2", "9", 5⟩, ⟨"§ 1, stk. 2", "9", 6⟩, ⟨"§ 1, stk. 2", "9", 8⟩, ⟨"§ 1, stk. 2", "9", 9⟩, ⟨"§ 3, stk. 2", "4", 1⟩, ⟨"§ 3, stk. 3", "4", 1⟩, ⟨"§ 3, stk. 4", "4", 1⟩, ⟨"§ 3, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 2", "6", 4⟩, ⟨"§ 4, stk. 3", "16", 0⟩, ⟨"§ 6, stk. 4", "1", 0⟩, ⟨"§ 7, stk. 2", "1", 0⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 7", "9", 6⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 16, stk. 2", "6", 3⟩, ⟨"§ 16, stk. 2", "7", 2⟩, ⟨"§ 16, stk. 2", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250065905

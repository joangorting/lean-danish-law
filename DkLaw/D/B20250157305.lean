import DkLaw.Basic

namespace DkLaw.D.B20250157305
open DkLaw

def law : Law :=
  ⟨"B20250157305", "/eli/lta/2025/1573", "BEKH",
   "Bekendtgørelse om anvendelse af plantebeskyttelsesmidler på golfbaner", "Golfbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "8", 2⟩, ⟨"§ 2", "8", 3⟩, ⟨"§ 2", "8", 5⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 8, stk. 2", "3", 0⟩, ⟨"§ 8, stk. 3", "2", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 2", "8", 2⟩, ⟨"§ 10, stk. 2", "8", 3⟩, ⟨"§ 10, stk. 2", "8", 5⟩, ⟨"§ 11, stk. 1", "7", 0⟩, ⟨"§ 11, stk. 2", "8", 2⟩, ⟨"§ 11, stk. 2", "8", 3⟩, ⟨"§ 11, stk. 2", "8", 5⟩, ⟨"§ 11, stk. 3", "9", 1⟩, ⟨"§ 11, stk. 3", "9", 2⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 13, stk. 1", "7", 1⟩, ⟨"§ 13, stk. 1", "8", 2⟩, ⟨"§ 13, stk. 1", "8", 3⟩, ⟨"§ 13, stk. 1", "8", 5⟩, ⟨"§ 13, stk. 1", "9", 1⟩, ⟨"§ 13, stk. 1", "9", 2⟩, ⟨"§ 13, stk. 1", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250157305

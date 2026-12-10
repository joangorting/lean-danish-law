import DkLaw.Basic

namespace DkLaw.D.B20240128305
open DkLaw

def law : Law :=
  ⟨"B20240128305", "/eli/lta/2024/1283", "BEKH",
   "Bekendtgørelse om produktionsafgift på æg og fjerkræ", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "11", 0⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "7", 3⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 1⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 5", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 4⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 2", "4", 2⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 3", "4", 3⟩, ⟨"§ 7, stk. 3", "4", 0⟩, ⟨"§ 7, stk. 3", "7", 0⟩, ⟨"§ 7, stk. 3", "8", 0⟩, ⟨"§ 7, stk. 4", "5", 1⟩, ⟨"§ 7, stk. 4", "5", 0⟩, ⟨"§ 7, stk. 4", "6", 1⟩, ⟨"§ 8, stk. 1", "4", 4⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 9", "7", 2⟩, ⟨"§ 9", "7", 3⟩, ⟨"§ 9", "7", 4⟩, ⟨"§ 9", "7", 5⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 12", "7", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 13, stk. 1", "7", 0⟩, ⟨"§ 13, stk. 1", "8", 0⟩, ⟨"§ 13, stk. 1", "10", 1⟩, ⟨"§ 13, stk. 1", "10", 4⟩, ⟨"§ 16, stk. 1", "2", 1⟩, ⟨"§ 16, stk. 1", "3", 1⟩, ⟨"§ 16, stk. 1", "4", 1⟩, ⟨"§ 16, stk. 1", "5", 1⟩, ⟨"§ 16, stk. 1", "6", 1⟩, ⟨"§ 16, stk. 1", "6", 2⟩, ⟨"§ 16, stk. 1", "7", 1⟩, ⟨"§ 16, stk. 1", "8", 2⟩, ⟨"§ 16, stk. 1", "7", 3⟩, ⟨"§ 16, stk. 1", "8", 1⟩, ⟨"§ 16, stk. 1", "10", 1⟩, ⟨"§ 16, stk. 1", "10", 2⟩, ⟨"§ 16, stk. 1", "13", 2⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19, stk. 3", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9", "§ 7, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240128305

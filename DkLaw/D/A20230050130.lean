import DkLaw.Basic

namespace DkLaw.D.A20230050130
open DkLaw

def law : Law :=
  ⟨"A20230050130", "/eli/lta/2023/501", "LOVH",
   "Lov om ansættelsesbeviser og visse arbejdsvilkår", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "6", 0⟩, ⟨"§ 1, stk. 5", "11", 0⟩, ⟨"§ 3, stk. 1", "3", 2⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 3⟩, ⟨"§ 4, stk. 3", "3", 3⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5", "3", 2⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 5", "4", 2⟩, ⟨"§ 5", "3", 4⟩, ⟨"§ 5", "4", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "3", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 12, stk. 1", "5", 0⟩, ⟨"§ 12, stk. 1", "16", 4⟩, ⟨"§ 12, stk. 2", "6", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 3", "1", 5⟩, ⟨"§ 12, stk. 3", "6", 0⟩, ⟨"§ 12, stk. 3", "11", 0⟩, ⟨"§ 13, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "16", 4⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 16, stk. 4", "3", 0⟩, ⟨"§ 16, stk. 4", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230050130

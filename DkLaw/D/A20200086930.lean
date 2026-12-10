import DkLaw.Basic

namespace DkLaw.D.A20200086930
open DkLaw

def law : Law :=
  ⟨"A20200086930", "/eli/lta/2020/869", "LOVH",
   "Lov om Seniorpensionsenheden", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 7, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 6, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "4", 0⟩, ⟨"§ 3", "4", 2⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 5", "5", 2⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 2", "7", 3⟩, ⟨"§ 9, stk. 2", "11", 3⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 2", "13", 0⟩, ⟨"§ 11, stk. 3", "12", 3⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 14, stk. 5", "14", 3⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 2", "14", 1⟩, ⟨"§ 16, stk. 1", "14", 1⟩, ⟨"§ 16, stk. 2", "14", 1⟩, ⟨"§ 16, stk. 2", "14", 3⟩, ⟨"§ 16, stk. 3", "14", 1⟩, ⟨"§ 16, stk. 3", "14", 3⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17, stk. 1", "1", 3⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19, stk. 2", "3", 0⟩, ⟨"§ 19, stk. 2", "4", 0⟩, ⟨"§ 19, stk. 3", "21", 0⟩, ⟨"§ 19, stk. 4", "17", 1⟩, ⟨"§ 19, stk. 5", "9", 2⟩, ⟨"§ 19, stk. 5", "11", 0⟩, ⟨"§ 19, stk. 6", "15", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200086930

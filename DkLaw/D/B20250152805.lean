import DkLaw.Basic

namespace DkLaw.D.B20250152805
open DkLaw

def law : Law :=
  ⟨"B20250152805", "/eli/lta/2025/1528", "BEKH",
   "Bekendtgørelse om tilskud til udtagning af arealer til etablering af klima-lavbund- og kvælstofvådområdeprojekter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 5, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 7, []⟩ .leaf) "22" ⟨"active", 7, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 4", "4", 0⟩, ⟨"§ 7, stk. 1", "8", 1⟩, ⟨"§ 7, stk. 2", "9", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 8, stk. 1", "7", 1⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 9, stk. 1", "7", 2⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 10, stk. 1", "11", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 1", "10", 2⟩, ⟨"§ 10, stk. 1", "10", 3⟩, ⟨"§ 10, stk. 1", "10", 4⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 11", "10", 1⟩, ⟨"§ 12, stk. 2", "16", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 2", "14", 3⟩, ⟨"§ 15, stk. 3", "17", 1⟩, ⟨"§ 15, stk. 3", "17", 2⟩, ⟨"§ 15, stk. 3", "17", 4⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 17, stk. 2", "10", 1⟩, ⟨"§ 17, stk. 3", "10", 1⟩, ⟨"§ 17, stk. 4", "15", 1⟩, ⟨"§ 19, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 1", "8", 0⟩, ⟨"§ 19, stk. 1", "9", 0⟩, ⟨"§ 21, stk. 1", "12", 0⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 21, stk. 7", "16", 2⟩, ⟨"§ 21, stk. 7", "21", 3⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 22, stk. 5", "22", 3⟩, ⟨"§ 22, stk. 5", "22", 4⟩, ⟨"§ 22, stk. 7", "22", 1⟩, ⟨"§ 24, stk. 1", "4", 0⟩, ⟨"§ 24, stk. 1", "8", 1⟩, ⟨"§ 24, stk. 1", "9", 1⟩, ⟨"§ 24, stk. 1", "15", 0⟩, ⟨"§ 24, stk. 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250152805

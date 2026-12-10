import DkLaw.Basic

namespace DkLaw.D.A20230040630
open DkLaw

def law : Law :=
  ⟨"A20230040630", "/eli/lta/2023/406", "LOVH",
   "Lov om adgang til anlæggelse af gruppesøgsmål til beskyttelse af forbrugernes kollektive interesser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 8, []⟩ .leaf) "17" ⟨"active", 8, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf)) "19" ⟨"active", 5, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 6, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "4", 0⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 2⟩, ⟨"§ 5, stk. 1", "3", 3⟩, ⟨"§ 5, stk. 2", "8", 2⟩, ⟨"§ 5, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 3", "3", 3⟩, ⟨"§ 5, stk. 4", "3", 2⟩, ⟨"§ 5, stk. 4", "3", 3⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 5⟩, ⟨"§ 7, stk. 2", "7", 3⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 2", "3", 2⟩, ⟨"§ 8, stk. 2", "3", 3⟩, ⟨"§ 13, stk. 1", "1", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 4", "1", 1⟩, ⟨"§ 16, stk. 6", "16", 5⟩, ⟨"§ 16, stk. 8", "18", 3⟩, ⟨"§ 16, stk. 8", "16", 2⟩, ⟨"§ 16, stk. 8", "16", 5⟩, ⟨"§ 16, stk. 8", "16", 7⟩, ⟨"§ 17, stk. 7", "17", 5⟩, ⟨"§ 17, stk. 7", "17", 6⟩, ⟨"§ 18, stk. 3", "16", 8⟩, ⟨"§ 18, stk. 3", "20", 0⟩, ⟨"§ 20, stk. 1", "13", 0⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 23, stk. 1", "13", 1⟩, ⟨"§ 23, stk. 1", "13", 2⟩, ⟨"§ 23, stk. 1", "20", 1⟩, ⟨"§ 23, stk. 3", "1", 2⟩, ⟨"§ 26, stk. 2", "26", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230040630

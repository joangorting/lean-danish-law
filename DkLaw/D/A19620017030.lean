import DkLaw.Basic

namespace DkLaw.D.A19620017030
open DkLaw

def law : Law :=
  ⟨"A19620017030", "/eli/lta/1962/170", "LOVH",
   "Lov om nukleare anlæg (atomanlæg) (Atomanlægsloven)", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)) "23" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 1, []⟩ .leaf)))) "28" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node .leaf "31" ⟨"active", 2, []⟩ .leaf)) "32" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 5, []⟩ .leaf) "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 3, []⟩ (.node .leaf "36" ⟨"active", 1, []⟩ .leaf))) "37" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 4, []⟩ .leaf) "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "40" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩, ⟨"§ 5, stk. 1", "25", 0⟩, ⟨"§ 5, stk. 1", "28", 0⟩, ⟨"§ 10", "9", 0⟩, ⟨"§ 13, stk. 2", "14", 0⟩, ⟨"§ 13, stk. 2", "15", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 2", "11", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 15", "25", 0⟩, ⟨"§ 15", "28", 0⟩, ⟨"§ 17, stk. 2", "14", 0⟩, ⟨"§ 20, stk. 1", "19", 2⟩, ⟨"§ 20, stk. 1", "21", 0⟩, ⟨"§ 20, stk. 2", "11", 0⟩, ⟨"§ 20, stk. 3", "23", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 23, stk. 2", "14", 0⟩, ⟨"§ 23, stk. 2", "21", 0⟩, ⟨"§ 23, stk. 3", "22", 2⟩, ⟨"§ 24, stk. 2", "1", 0⟩, ⟨"§ 24, stk. 3", "33", 3⟩, ⟨"§ 25", "21", 0⟩, ⟨"§ 26", "25", 0⟩, ⟨"§ 27", "25", 0⟩, ⟨"§ 29", "21", 0⟩, ⟨"§ 30", "24", 2⟩, ⟨"§ 30", "21", 0⟩, ⟨"§ 30", "31", 0⟩, ⟨"§ 31, stk. 1", "21", 0⟩, ⟨"§ 31, stk. 2", "33", 0⟩, ⟨"§ 32, stk. 1", "29", 0⟩, ⟨"§ 32, stk. 1", "31", 0⟩, ⟨"§ 32, stk. 2", "29", 0⟩, ⟨"§ 32, stk. 2", "23", 1⟩, ⟨"§ 32, stk. 2", "22", 1⟩, ⟨"§ 32, stk. 2", "22", 2⟩, ⟨"§ 33, stk. 1", "19", 1⟩, ⟨"§ 34, stk. 1", "21", 0⟩, ⟨"§ 34, stk. 2", "34", 1⟩, ⟨"§ 35, stk. 1", "14", 0⟩, ⟨"§ 35, stk. 1", "28", 0⟩, ⟨"§ 38, stk. 2", "7", 0⟩, ⟨"§ 38, stk. 2", "25", 0⟩, ⟨"§ 38, stk. 2", "31", 1⟩, ⟨"§ 38, stk. 2", "35", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19620017030

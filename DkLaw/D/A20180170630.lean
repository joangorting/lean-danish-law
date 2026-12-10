import DkLaw.Basic

namespace DkLaw.D.A20180170630
open DkLaw

def law : Law :=
  ⟨"A20180170630", "/eli/lta/2018/1706", "LOVH",
   "Lov om indsamling, anvendelse og opbevaring af oplysninger om flypassagerer (PNR-loven)", "PNR-loven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 3, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 4, []⟩ (.node .leaf "21" ⟨"active", 6, []⟩ .leaf)) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 5, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)))) "26" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 1, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "15", 3⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 7, stk. 2", "15", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "25", 1⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "15", 3⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 3", "15", 3⟩, ⟨"§ 18, stk. 2", "4", 3⟩, ⟨"§ 18, stk. 2", "15", 3⟩, ⟨"§ 20, stk. 1", "16", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 4", "25", 1⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 2⟩, ⟨"§ 21, stk. 1", "7", 2⟩, ⟨"§ 21, stk. 2", "7", 2⟩, ⟨"§ 21, stk. 3", "7", 2⟩, ⟨"§ 21, stk. 3", "15", 3⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 28, stk. 1", "3", 1⟩, ⟨"§ 28, stk. 1", "4", 3⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 36, stk. 2", "32", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20180170630

import DkLaw.Basic

namespace DkLaw.D.A20220087130
open DkLaw

def law : Law :=
  ⟨"A20220087130", "/eli/lta/2022/871", "LOVH",
   "Lov om Danmarks Eksport- og Investeringsfond", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 7, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node .leaf "18" ⟨"active", 5, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 2, []⟩ (.node .leaf "27" ⟨"active", 2, []⟩ .leaf)))) "28" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 2, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 4, []⟩ .leaf)) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node .leaf "37" ⟨"active", 1, []⟩ .leaf))) "38" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf) "40" ⟨"active", 1, []⟩ (.node .leaf "41" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 1", "5", 2⟩, ⟨"§ 16, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 24, stk. 1", "20", 1⟩, ⟨"§ 26, stk. 2", "10", 1⟩, ⟨"§ 26, stk. 2", "10", 2⟩, ⟨"§ 28, stk. 1", "5", 2⟩, ⟨"§ 28, stk. 2", "17", 4⟩, ⟨"§ 28, stk. 2", "27", 2⟩, ⟨"§ 28, stk. 2", "20", 1⟩, ⟨"§ 28, stk. 3", "9", 0⟩, ⟨"§ 28, stk. 3", "20", 1⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 30, stk. 2", "32", 0⟩, ⟨"§ 30, stk. 2", "35", 0⟩, ⟨"§ 30, stk. 2", "37", 0⟩, ⟨"§ 30, stk. 2", "40", 0⟩, ⟨"§ 32, stk. 4", "32", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20220087130

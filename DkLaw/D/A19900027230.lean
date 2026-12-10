import DkLaw.Basic

namespace DkLaw.D.A19900027230
open DkLaw

def law : Law :=
  ⟨"A19900027230", "/eli/lta/1990/272", "LOVH",
   "Lov om handelsagenter og handelsrejsende", "Handelsagentloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "30" ⟨"active", 3, []⟩ .leaf)) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 2, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "22", 0⟩, ⟨"§ 1, stk. 2", "25", 0⟩, ⟨"§ 1, stk. 2", "27", 0⟩, ⟨"§ 1, stk. 3", "22", 0⟩, ⟨"§ 1, stk. 3", "25", 0⟩, ⟨"§ 1, stk. 3", "27", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 3", "9", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 23", "22", 0⟩, ⟨"§ 23", "22", 1⟩, ⟨"§ 26", "25", 0⟩, ⟨"§ 27", "25", 0⟩, ⟨"§ 28", "25", 0⟩, ⟨"§ 29", "25", 0⟩, ⟨"§ 29", "28", 0⟩, ⟨"§ 33", "9", 0⟩, ⟨"§ 33", "10", 0⟩, ⟨"§ 33", "11", 1⟩, ⟨"§ 33", "12", 1⟩, ⟨"§ 33", "13", 1⟩, ⟨"§ 33", "14", 1⟩, ⟨"§ 33", "14", 2⟩, ⟨"§ 33", "14", 3⟩, ⟨"§ 33", "14", 5⟩, ⟨"§ 33", "15", 1⟩, ⟨"§ 33", "15", 2⟩, ⟨"§ 33", "15", 3⟩, ⟨"§ 34", "16", 0⟩, ⟨"§ 34", "21", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19900027230

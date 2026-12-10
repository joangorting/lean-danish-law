import DkLaw.Basic

namespace DkLaw.D.B20260059505
open DkLaw

def law : Law :=
  ⟨"B20260059505", "/eli/lta/2026/595", "BEKH",
   "Bekendtgørelse om indretning af tekniske hjælpemidler", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 9, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 3, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 2, []⟩ .leaf)))) "32" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 5, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf)) "36" ⟨"active", 1, []⟩ (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 4, []⟩ .leaf)) "39" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 4, []⟩ (.node (.node .leaf "42" ⟨"active", 2, []⟩ .leaf) "43" ⟨"active", 1, []⟩ .leaf))) "44" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 1, []⟩ (.node .leaf "47" ⟨"active", 1, []⟩ .leaf)) "48" ⟨"active", 1, []⟩ (.node (.node .leaf "49" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf)) "50" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "51" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 38, stk. 2", "38", 1⟩, ⟨"§ 38, stk. 3", "38", 1⟩, ⟨"§ 42, stk. 2", "42", 1⟩, ⟨"§ 44", "43", 0⟩, ⟨"§ 50", "4", 1⟩, ⟨"§ 50", "4", 2⟩, ⟨"§ 50", "4", 3⟩, ⟨"§ 50", "5", 0⟩, ⟨"§ 50", "47", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260059505

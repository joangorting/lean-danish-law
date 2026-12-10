import DkLaw.Basic

namespace DkLaw.D.A20040028130
open DkLaw

def law : Law :=
  ⟨"A20040028130", "/eli/lta/2004/281", "LOVH",
   "Lov om medarbejderindflydelse i SE-selskaber", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 11, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 6, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 3, []⟩ .leaf)) "26" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 2, []⟩ .leaf)))) "31" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 4, []⟩ .leaf)) "37" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 2, []⟩ .leaf))) "42" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "43" ⟨"active", 2, []⟩ .leaf) "44" ⟨"active", 3, []⟩ .leaf) "45" ⟨"active", 1, []⟩ (.node (.node .leaf "46" ⟨"active", 3, []⟩ .leaf) "47" ⟨"active", 1, []⟩ .leaf)) "48" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 0⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "9", 0⟩, ⟨"§ 1, stk. 2", "21", 3⟩, ⟨"§ 1, stk. 2", "21", 4⟩, ⟨"§ 1, stk. 2", "36", 0⟩, ⟨"§ 1, stk. 2", "39", 0⟩, ⟨"§ 5", "12", 0⟩, ⟨"§ 5", "19", 0⟩, ⟨"§ 5", "3", 2⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 1", "15", 0⟩, ⟨"§ 14, stk. 1", "16", 0⟩, ⟨"§ 17", "11", 0⟩, ⟨"§ 19", "12", 0⟩, ⟨"§ 19", "11", 0⟩, ⟨"§ 19", "16", 0⟩, ⟨"§ 21, stk. 2", "3", 0⟩, ⟨"§ 23", "21", 2⟩, ⟨"§ 24, stk. 1", "11", 0⟩, ⟨"§ 24, stk. 2", "17", 0⟩, ⟨"§ 24, stk. 3", "12", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27", "41", 1⟩, ⟨"§ 36, stk. 1", "35", 0⟩, ⟨"§ 36, stk. 2", "36", 1⟩, ⟨"§ 36, stk. 3", "36", 1⟩, ⟨"§ 37, stk. 1", "36", 1⟩, ⟨"§ 42", "41", 0⟩, ⟨"§ 42", "11", 0⟩, ⟨"§ 44, stk. 1", "17", 1⟩, ⟨"§ 44, stk. 2", "44", 1⟩, ⟨"§ 44, stk. 3", "44", 1⟩, ⟨"§ 45", "41", 1⟩, ⟨"§ 46, stk. 1", "3", 0⟩, ⟨"§ 46, stk. 1", "25", 0⟩, ⟨"§ 46, stk. 1", "26", 0⟩, ⟨"§ 46, stk. 1", "36", 4⟩, ⟨"§ 46, stk. 1", "37", 0⟩, ⟨"§ 46, stk. 1", "38", 0⟩, ⟨"§ 46, stk. 1", "39", 0⟩, ⟨"§ 46, stk. 1", "44", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20040028130

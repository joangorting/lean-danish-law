import DkLaw.Basic

namespace DkLaw.D.A20230032130
open DkLaw

def law : Law :=
  ⟨"A20230032130", "/eli/lta/2023/321", "LOVH",
   "Lov om etablering af statsgaranti på lån til udskiftning af olie- eller gasfyr med en anden opvarmningskilde i landdistriktsområder uden for fjernvarmenettet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 7, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)) "26" ⟨"active", 3, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 1⟩, ⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 3", "23", 1⟩, ⟨"§ 5", "1", 2⟩, ⟨"§ 6, stk. 1", "9", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 6, stk. 1", "11", 0⟩, ⟨"§ 6, stk. 2", "26", 0⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 7, stk. 2", "2", 2⟩, ⟨"§ 8", "2", 1⟩, ⟨"§ 8", "7", 2⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 1", "2", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 12, stk. 1", "2", 1⟩, ⟨"§ 12, stk. 4", "20", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 1", "5", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 5", "2", 1⟩, ⟨"§ 14, stk. 5", "11", 0⟩, ⟨"§ 14, stk. 6", "2", 1⟩, ⟨"§ 14, stk. 6", "11", 0⟩, ⟨"§ 14, stk. 7", "14", 1⟩, ⟨"§ 14, stk. 7", "14", 2⟩, ⟨"§ 14, stk. 7", "14", 3⟩, ⟨"§ 14, stk. 7", "14", 4⟩, ⟨"§ 14, stk. 7", "14", 5⟩, ⟨"§ 14, stk. 7", "14", 6⟩, ⟨"§ 15, stk. 1", "2", 1⟩, ⟨"§ 15, stk. 2", "11", 0⟩, ⟨"§ 16, stk. 1", "12", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "10", 1⟩, ⟨"§ 17, stk. 1", "10", 2⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 18, stk. 1", "22", 1⟩, ⟨"§ 18, stk. 2", "23", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 22, stk. 2", "23", 1⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 23, stk. 1", "1", 2⟩, ⟨"§ 23, stk. 1", "18", 0⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 25", "14", 4⟩, ⟨"§ 25", "15", 0⟩, ⟨"§ 25", "18", 0⟩, ⟨"§ 25", "26", 1⟩, ⟨"§ 26, stk. 1", "1", 0⟩, ⟨"§ 26, stk. 1", "5", 0⟩, ⟨"§ 26, stk. 1", "10", 0⟩, ⟨"§ 26, stk. 1", "2", 1⟩, ⟨"§ 26, stk. 1", "12", 3⟩, ⟨"§ 26, stk. 1", "23", 1⟩, ⟨"§ 27", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20230032130

import DkLaw.Basic

namespace DkLaw.D.A20200001229
open DkLaw

def law : Law :=
  ⟨"A20200001229", "/eli/lta/2020/12", "LBKH",
   "Bekendtgørelse af lov om valg til menighedsråd", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "13 a" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"repealed", 0, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "24 a" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 7, []⟩ .leaf) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf)))) "3" ⟨"active", 12, []⟩ (.node (.node (.node (.node (.node .leaf "3 a" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node (.node .leaf "32" ⟨"repealed", 0, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf)) "34" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34 a" ⟨"active", 2, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf))) "5" ⟨"active", 8, []⟩ (.node (.node (.node (.node .leaf "5 a" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "6 a" ⟨"active", 8, []⟩ (.node (.node .leaf "6 b" ⟨"active", 2, []⟩ .leaf) "6 c" ⟨"active", 3, []⟩ .leaf)) "6 d" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6 e" ⟨"active", 2, []⟩ .leaf) "6 f" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "6 e", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 11", "3", 7⟩, ⟨"§ 3, stk. 11", "3", 10⟩, ⟨"§ 3 a, stk. 2", "3 a", 1⟩, ⟨"§ 3 a, stk. 3", "3 a", 1⟩, ⟨"§ 6, stk. 3", "30", 0⟩, ⟨"§ 6 b, stk. 1", "6 e", 0⟩, ⟨"§ 6 e, stk. 2", "6 b", 1⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12, stk. 4", "6 f", 1⟩, ⟨"§ 12, stk. 5", "12", 2⟩, ⟨"§ 24 a, stk. 4", "24 a", 3⟩, ⟨"§ 25", "26", 0⟩, ⟨"§ 25", "29", 0⟩, ⟨"§ 26, stk. 2", "27", 0⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 27", "26", 2⟩, ⟨"§ 28", "26", 0⟩, ⟨"§ 28", "27", 0⟩, ⟨"§ 31, stk. 1", "33", 0⟩, ⟨"§ 36", "35", 0⟩, ⟨"§ 36", "3", 0⟩, ⟨"§ 36", "4", 1⟩, ⟨"§ 36", "6", 0⟩, ⟨"§ 36", "10", 0⟩, ⟨"§ 36", "14", 1⟩, ⟨"§ 36", "17", 0⟩, ⟨"§ 36", "44", 0⟩, ⟨"§ 36", "48", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 36", "§ 44", "missing_para"⟩, ⟨"§ 36", "§ 48", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200001229

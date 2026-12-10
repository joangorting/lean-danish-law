import DkLaw.Basic

namespace DkLaw.D.A20160019329
open DkLaw

def law : Law :=
  ⟨"A20160019329", "/eli/lta/2016/193", "LBKH",
   "Bekendtgørelse af lov om aftaler og andre retshandler på formuerettens område", "Aftaleloven",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)))) "30" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ .leaf)) "36" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "37" ⟨"repealed", 0, []⟩ .leaf) "38" ⟨"repealed", 0, []⟩ .leaf) "38 a" ⟨"active", 3, []⟩ (.node (.node .leaf "38 b" ⟨"active", 2, []⟩ .leaf) "38 c" ⟨"active", 2, []⟩ .leaf))) "38 d" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf) "40" ⟨"active", 1, []⟩ (.node (.node .leaf "41" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ (.node .leaf "9 a" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 1", "9", 0⟩, ⟨"§ 9 a", "1", 0⟩, ⟨"§ 9 a", "9", 0⟩, ⟨"§ 11, stk. 2", "18", 0⟩, ⟨"§ 12, stk. 1", "13", 0⟩, ⟨"§ 12, stk. 1", "16", 0⟩, ⟨"§ 12, stk. 2", "13", 0⟩, ⟨"§ 14, stk. 2", "17", 0⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 21, stk. 1", "18", 0⟩, ⟨"§ 22", "18", 0⟩, ⟨"§ 23", "18", 0⟩, ⟨"§ 27, stk. 2", "7", 0⟩, ⟨"§ 27, stk. 2", "32", 0⟩, ⟨"§ 29", "28", 0⟩, ⟨"§ 36, stk. 2", "36", 1⟩, ⟨"§ 38 a, stk. 3", "38 a", 2⟩, ⟨"§ 38 c, stk. 1", "36", 1⟩, ⟨"§ 38 c, stk. 2", "36", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160019329

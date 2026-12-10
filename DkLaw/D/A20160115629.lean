import DkLaw.Basic

namespace DkLaw.D.A20160115629
open DkLaw

def law : Law :=
  ⟨"A20160115629", "/eli/lta/2016/1156", "LBKH",
   "Bekendtgørelse af lov om folkekirkens kirkebygninger og kirkegårde", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"repealed", 0, []⟩ .leaf)) "12" ⟨"active", 5, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "22 a" ⟨"active", 4, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)))) "30" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ (.node .leaf "33" ⟨"active", 1, []⟩ .leaf)) "34" ⟨"active", 1, []⟩ (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 3, []⟩ .leaf)) "37" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "38" ⟨"repealed", 0, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf) "41" ⟨"active", 1, []⟩ (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"repealed", 0, []⟩ .leaf))) "44" ⟨"repealed", 0, []⟩ (.node (.node (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 1, []⟩ .leaf) "47" ⟨"active", 1, []⟩ (.node (.node .leaf "47 a" ⟨"active", 1, []⟩ .leaf) "48" ⟨"active", 2, []⟩ .leaf)) "49" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 13, stk. 1", "17", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 1", "14", 1⟩, ⟨"§ 15, stk. 1", "14", 2⟩, ⟨"§ 15, stk. 1", "16", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 17, stk. 2", "18", 0⟩, ⟨"§ 21, stk. 1", "26", 0⟩, ⟨"§ 21, stk. 3", "26", 0⟩, ⟨"§ 22, stk. 1", "21", 3⟩, ⟨"§ 22 a, stk. 1", "26", 0⟩, ⟨"§ 26", "24", 0⟩, ⟨"§ 27", "24", 0⟩, ⟨"§ 27", "26", 0⟩, ⟨"§ 28, stk. 1", "26", 0⟩, ⟨"§ 28, stk. 2", "31", 0⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29", "25", 0⟩, ⟨"§ 29", "26", 0⟩, ⟨"§ 31", "26", 0⟩, ⟨"§ 42", "24", 0⟩, ⟨"§ 42", "26", 0⟩, ⟨"§ 42", "33", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20160115629

import DkLaw.Basic

namespace DkLaw.D.B20090096005
open DkLaw

def law : Law :=
  ⟨"B20090096005", "/eli/lta/2009/960", "BEKH",
   "Bekendtgørelse for Færøerne om tvangsbehandling, fiksering, tvangsprotokoller m.v. på psykiatriske afdelinger", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 6, []⟩ .leaf) "25" ⟨"active", 7, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 7, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 5, []⟩ .leaf)))) "31" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf)) "37" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node (.node .leaf "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 2, []⟩ .leaf))) "42" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "43" ⟨"active", 1, []⟩ .leaf) "44" ⟨"active", 1, []⟩ .leaf) "45" ⟨"active", 2, []⟩ (.node (.node .leaf "46" ⟨"active", 3, []⟩ .leaf) "47" ⟨"active", 1, []⟩ .leaf)) "48" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 7", "1", 1⟩, ⟨"§ 8", "1", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17, stk. 3", "35", 0⟩, ⟨"§ 19", "18", 1⟩, ⟨"§ 29, stk. 1", "21", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 5", "29", 1⟩, ⟨"§ 29, stk. 6", "29", 5⟩, ⟨"§ 34", "16", 2⟩, ⟨"§ 39", "28", 0⟩, ⟨"§ 40", "29", 0⟩, ⟨"§ 42, stk. 2", "42", 1⟩, ⟨"§ 46, stk. 1", "32", 0⟩, ⟨"§ 46, stk. 1", "40", 0⟩, ⟨"§ 46, stk. 1", "43", 0⟩, ⟨"§ 46, stk. 1", "44", 0⟩, ⟨"§ 46, stk. 3", "46", 1⟩, ⟨"§ 47", "46", 1⟩, ⟨"§ 47", "46", 2⟩, ⟨"§ 47", "32", 0⟩, ⟨"§ 47", "40", 0⟩, ⟨"§ 47", "43", 0⟩, ⟨"§ 47", "44", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090096005

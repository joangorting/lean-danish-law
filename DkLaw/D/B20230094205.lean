import DkLaw.Basic

namespace DkLaw.D.B20230094205
open DkLaw

def law : Law :=
  ⟨"B20230094205", "/eli/lta/2023/942", "BEKH",
   "Bekendtgørelse for Færøerne om indsattes adgang til at medtage, besidde og råde over egne genstande m.v. og penge i Færøerne Arrest (genstandsbekendtgørelsen)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "29", 1⟩, ⟨"§ 2, stk. 2", "26", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 2", "26", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 6, stk. 1", "25", 0⟩, ⟨"§ 10", "11", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 14", "10", 0⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 17, stk. 1", "17", 3⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19, stk. 2", "20", 2⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 23, stk. 2", "2", 2⟩, ⟨"§ 23, stk. 2", "3", 2⟩, ⟨"§ 27", "23", 0⟩, ⟨"§ 27", "26", 0⟩, ⟨"§ 29, stk. 2", "2", 1⟩, ⟨"§ 29, stk. 2", "3", 1⟩, ⟨"§ 29, stk. 2", "6", 1⟩, ⟨"§ 29, stk. 2", "9", 0⟩, ⟨"§ 29, stk. 2", "17", 1⟩, ⟨"§ 29, stk. 2", "18", 0⟩, ⟨"§ 29, stk. 3", "7", 0⟩, ⟨"§ 29, stk. 3", "8", 0⟩, ⟨"§ 29, stk. 3", "17", 2⟩, ⟨"§ 29, stk. 3", "22", 0⟩, ⟨"§ 29, stk. 3", "25", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230094205

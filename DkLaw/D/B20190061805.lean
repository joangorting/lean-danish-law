import DkLaw.Basic

namespace DkLaw.D.B20190061805
open DkLaw

def law : Law :=
  ⟨"B20190061805", "/eli/lta/2019/618", "BEKH",
   "Bekendtgørelse om indsattes adgang til at medtage, besidde og råde over egne genstande m.v. og penge i kriminalforsorgens institutioner (genstandsbekendtgørelsen)", "Genstandsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 4, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 1⟩, ⟨"§ 1, stk. 2", "17", 0⟩, ⟨"§ 1, stk. 2", "22", 0⟩, ⟨"§ 1, stk. 2", "24", 0⟩, ⟨"§ 1, stk. 2", "29", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 1", "8", 0⟩, ⟨"§ 3, stk. 1", "11", 0⟩, ⟨"§ 3, stk. 1", "2", 3⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 6, stk. 1", "25", 0⟩, ⟨"§ 8, stk. 1", "12", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 10", "12", 0⟩, ⟨"§ 12", "8", 0⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 18, stk. 1", "19", 0⟩, ⟨"§ 18, stk. 1", "21", 0⟩, ⟨"§ 18, stk. 1", "22", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 20, stk. 2", "21", 2⟩, ⟨"§ 23, stk. 2", "2", 2⟩, ⟨"§ 23, stk. 2", "3", 3⟩, ⟨"§ 27", "24", 0⟩, ⟨"§ 27", "26", 0⟩, ⟨"§ 29, stk. 2", "2", 0⟩, ⟨"§ 29, stk. 2", "3", 1⟩, ⟨"§ 29, stk. 2", "6", 1⟩, ⟨"§ 29, stk. 2", "7", 0⟩, ⟨"§ 29, stk. 2", "16", 2⟩, ⟨"§ 29, stk. 2", "18", 2⟩, ⟨"§ 29, stk. 2", "19", 0⟩, ⟨"§ 29, stk. 2", "22", 0⟩, ⟨"§ 29, stk. 2", "25", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190061805

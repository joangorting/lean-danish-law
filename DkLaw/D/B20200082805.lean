import DkLaw.Basic

namespace DkLaw.D.B20200082805
open DkLaw

def law : Law :=
  ⟨"B20200082805", "/eli/lta/2020/828", "BEKH",
   "Bekendtgørelse om optagelse på valglisten til bindende kommunale folkeafstemninger af statsborgere i en af de øvrige medlemsstater i Den Europæiske Union, der lovligt har bopæl i Danmark uden at være ", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "6", 0⟩, ⟨"§ 1, stk. 2", "2", 0⟩, ⟨"§ 1, stk. 2", "6", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 4, stk. 3", "1", 1⟩, ⟨"§ 4, stk. 5", "1", 2⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "1", 1⟩, ⟨"§ 7", "1", 3⟩, ⟨"§ 7", "1", 2⟩, ⟨"§ 7", "1", 4⟩, ⟨"§ 7", "5", 1⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "6", 1⟩, ⟨"§ 8", "4", 0⟩, ⟨"§ 8", "5", 1⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 9, stk. 1", "5", 1⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10", "12", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 1", "13", 2⟩, ⟨"§ 13, stk. 2", "15", 1⟩, ⟨"§ 13, stk. 2", "14", 2⟩, ⟨"§ 14, stk. 3", "1", 0⟩, ⟨"§ 14, stk. 3", "6", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 2", "12", 0⟩, ⟨"§ 16, stk. 3", "14", 0⟩, ⟨"§ 16, stk. 3", "15", 0⟩, ⟨"§ 17, stk. 2", "12", 0⟩, ⟨"§ 17, stk. 2", "19", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 19", "12", 0⟩, ⟨"§ 19", "1", 0⟩, ⟨"§ 19", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200082805

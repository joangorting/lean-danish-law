import DkLaw.Basic

namespace DkLaw.D.B20210256705
open DkLaw

def law : Law :=
  ⟨"B20210256705", "/eli/lta/2021/2567", "BEKH",
   "Bekendtgørelse om udvidet baggrundskontrol og sikkerhedsgodkendelse af personer, som har funktioner inden for luftfartssikkerhed (security)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 3, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 7, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf))) "20" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "4", 1⟩, ⟨"§ 1", "17", 1⟩, ⟨"§ 1", "17", 2⟩, ⟨"§ 2, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 2", "15", 1⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 3", "15", 1⟩, ⟨"§ 5, stk. 3", "3", 0⟩, ⟨"§ 5, stk. 4", "5", 5⟩, ⟨"§ 6", "9", 1⟩, ⟨"§ 6", "15", 1⟩, ⟨"§ 7, stk. 1", "14", 1⟩, ⟨"§ 7, stk. 2", "14", 2⟩, ⟨"§ 7, stk. 2", "18", 1⟩, ⟨"§ 7, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 3", "14", 2⟩, ⟨"§ 7, stk. 3", "18", 1⟩, ⟨"§ 9, stk. 1", "14", 1⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 2", "14", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "14", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 12", "14", 0⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 13", "3", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 2", "15", 2⟩, ⟨"§ 16, stk. 2", "15", 3⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17, stk. 1", "4", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "4", 3⟩, ⟨"§ 17, stk. 3", "18", 1⟩, ⟨"§ 17, stk. 5", "14", 1⟩, ⟨"§ 17, stk. 7", "5", 5⟩, ⟨"§ 18, stk. 1", "17", 1⟩, ⟨"§ 18, stk. 1", "17", 2⟩, ⟨"§ 18, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 2", "17", 2⟩, ⟨"§ 19, stk. 1", "17", 1⟩, ⟨"§ 19, stk. 1", "17", 2⟩, ⟨"§ 19, stk. 2", "17", 1⟩, ⟨"§ 19, stk. 2", "17", 2⟩, ⟨"§ 19, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 21, stk. 1", "14", 1⟩, ⟨"§ 21, stk. 1", "14", 2⟩, ⟨"§ 21, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 2", "20", 3⟩, ⟨"§ 22, stk. 1", "5", 1⟩, ⟨"§ 22, stk. 1", "5", 2⟩, ⟨"§ 22, stk. 1", "5", 3⟩, ⟨"§ 22, stk. 1", "5", 4⟩, ⟨"§ 22, stk. 1", "6", 0⟩, ⟨"§ 22, stk. 1", "7", 0⟩, ⟨"§ 22, stk. 1", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210256705

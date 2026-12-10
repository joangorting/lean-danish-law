import DkLaw.Basic

namespace DkLaw.D.B20230134605
open DkLaw

def law : Law :=
  ⟨"B20230134605", "/eli/lta/2023/1346", "BEKH",
   "Bekendtgørelse om revisionens gennemførelse i Arbejdsmarkedets Tillægspension, Arbejdsmarkedets Erhvervssikring og LD Fonde", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 5, []⟩ .leaf) "19" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 4, []⟩ .leaf)) "20" ⟨"active", 6, []⟩ (.node (.node .leaf "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 2, []⟩ .leaf)))) "24" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 3, []⟩ (.node .leaf "27" ⟨"active", 3, []⟩ .leaf)) "28" ⟨"active", 4, []⟩ (.node (.node .leaf "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 3, []⟩ .leaf))) "31" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "9", 0⟩, ⟨"§ 1, stk. 3", "11", 0⟩, ⟨"§ 1, stk. 3", "14", 0⟩, ⟨"§ 1, stk. 3", "21", 1⟩, ⟨"§ 1, stk. 3", "27", 0⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "15", 0⟩, ⟨"§ 6", "5", 1⟩, ⟨"§ 6", "5", 0⟩, ⟨"§ 8", "5", 0⟩, ⟨"§ 15", "16", 0⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 16", "24", 0⟩, ⟨"§ 19, stk. 3", "18", 2⟩, ⟨"§ 19, stk. 3", "20", 1⟩, ⟨"§ 19, stk. 3", "20", 2⟩, ⟨"§ 19, stk. 3", "20", 3⟩, ⟨"§ 19, stk. 3", "21", 2⟩, ⟨"§ 19, stk. 3", "21", 3⟩, ⟨"§ 19, stk. 3", "21", 5⟩, ⟨"§ 20, stk. 2", "18", 3⟩, ⟨"§ 20, stk. 2", "18", 4⟩, ⟨"§ 20, stk. 3", "30", 0⟩, ⟨"§ 24, stk. 2", "20", 3⟩, ⟨"§ 24, stk. 2", "20", 4⟩, ⟨"§ 24, stk. 2", "30", 2⟩, ⟨"§ 28, stk. 2", "21", 5⟩, ⟨"§ 28, stk. 4", "5", 3⟩, ⟨"§ 28, stk. 4", "5", 4⟩, ⟨"§ 28, stk. 4", "6", 0⟩, ⟨"§ 28, stk. 4", "16", 0⟩, ⟨"§ 30, stk. 1", "20", 3⟩, ⟨"§ 30, stk. 1", "20", 4⟩, ⟨"§ 30, stk. 1", "25", 2⟩, ⟨"§ 30, stk. 1", "25", 3⟩, ⟨"§ 30, stk. 2", "24", 0⟩, ⟨"§ 31, stk. 1", "2", 0⟩, ⟨"§ 31, stk. 1", "4", 0⟩, ⟨"§ 31, stk. 1", "5", 1⟩, ⟨"§ 31, stk. 1", "6", 0⟩, ⟨"§ 31, stk. 1", "7", 0⟩, ⟨"§ 31, stk. 1", "15", 0⟩, ⟨"§ 31, stk. 1", "16", 0⟩, ⟨"§ 31, stk. 1", "17", 1⟩, ⟨"§ 31, stk. 1", "17", 2⟩, ⟨"§ 31, stk. 1", "18", 1⟩, ⟨"§ 31, stk. 1", "18", 2⟩, ⟨"§ 31, stk. 1", "18", 3⟩, ⟨"§ 31, stk. 1", "18", 4⟩, ⟨"§ 31, stk. 1", "19", 3⟩, ⟨"§ 31, stk. 1", "20", 0⟩, ⟨"§ 31, stk. 1", "22", 0⟩, ⟨"§ 31, stk. 1", "23", 1⟩, ⟨"§ 31, stk. 1", "24", 1⟩, ⟨"§ 31, stk. 1", "25", 1⟩, ⟨"§ 31, stk. 1", "26", 0⟩, ⟨"§ 31, stk. 1", "27", 0⟩, ⟨"§ 31, stk. 1", "28", 1⟩, ⟨"§ 31, stk. 1", "28", 2⟩, ⟨"§ 31, stk. 1", "28", 3⟩, ⟨"§ 31, stk. 1", "29", 0⟩, ⟨"§ 31, stk. 1", "30", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230134605

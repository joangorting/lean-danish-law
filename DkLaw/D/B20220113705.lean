import DkLaw.Basic

namespace DkLaw.D.B20220113705
open DkLaw

def law : Law :=
  ⟨"B20220113705", "/eli/lta/2022/1137", "BEKH",
   "Bekendtgørelse for Grønland om registrering og offentliggørelse af oplysninger om ejere i Erhvervsstyrelsen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 5, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 3, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 4, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 1", "4", 2⟩, ⟨"§ 7, stk. 1", "3", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 14, stk. 1", "12", 2⟩, ⟨"§ 14, stk. 1", "13", 2⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 1", "17", 0⟩, ⟨"§ 19, stk. 1", "4", 0⟩, ⟨"§ 19, stk. 1", "26", 0⟩, ⟨"§ 19, stk. 2", "4", 0⟩, ⟨"§ 19, stk. 2", "5", 0⟩, ⟨"§ 19, stk. 2", "8", 0⟩, ⟨"§ 19, stk. 2", "16", 0⟩, ⟨"§ 20, stk. 1", "4", 0⟩, ⟨"§ 20, stk. 1", "26", 0⟩, ⟨"§ 20, stk. 2", "17", 0⟩, ⟨"§ 20, stk. 2", "18", 0⟩, ⟨"§ 21, stk. 3", "2", 0⟩, ⟨"§ 21, stk. 3", "7", 0⟩, ⟨"§ 23, stk. 1", "21", 0⟩, ⟨"§ 24, stk. 1", "21", 0⟩, ⟨"§ 24, stk. 1", "22", 0⟩, ⟨"§ 25, stk. 3", "3", 0⟩, ⟨"§ 27, stk. 1", "2", 0⟩, ⟨"§ 27, stk. 1", "7", 0⟩, ⟨"§ 27, stk. 2", "3", 1⟩, ⟨"§ 27, stk. 2", "3", 3⟩, ⟨"§ 27, stk. 3", "5", 0⟩, ⟨"§ 27, stk. 3", "9", 0⟩, ⟨"§ 27, stk. 3", "11", 0⟩, ⟨"§ 27, stk. 3", "14", 0⟩, ⟨"§ 27, stk. 3", "16", 0⟩, ⟨"§ 27, stk. 3", "17", 0⟩, ⟨"§ 27, stk. 3", "18", 0⟩, ⟨"§ 27, stk. 3", "19", 0⟩, ⟨"§ 27, stk. 3", "20", 0⟩, ⟨"§ 28, stk. 2", "29", 0⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 1⟩, ⟨"§ 30", "1", 0⟩, ⟨"§ 30", "2", 0⟩, ⟨"§ 30", "5", 0⟩, ⟨"§ 30", "7", 0⟩, ⟨"§ 30", "9", 0⟩, ⟨"§ 30", "11", 0⟩, ⟨"§ 30", "14", 0⟩, ⟨"§ 30", "16", 0⟩, ⟨"§ 30", "17", 0⟩, ⟨"§ 30", "18", 0⟩, ⟨"§ 30", "19", 1⟩, ⟨"§ 30", "20", 1⟩, ⟨"§ 31, stk. 2", "5", 0⟩, ⟨"§ 31, stk. 2", "7", 1⟩, ⟨"§ 31, stk. 2", "9", 0⟩, ⟨"§ 31, stk. 2", "11", 0⟩, ⟨"§ 31, stk. 2", "16", 0⟩, ⟨"§ 31, stk. 2", "18", 0⟩, ⟨"§ 31, stk. 2", "19", 0⟩, ⟨"§ 31, stk. 3", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220113705

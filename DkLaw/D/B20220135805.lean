import DkLaw.Basic

namespace DkLaw.D.B20220135805
open DkLaw

def law : Law :=
  ⟨"B20220135805", "/eli/lta/2022/1358", "BEKH",
   "Bekendtgørelse om administration af de decentrale erhvervsfremmemidler fra Danmarks Erhvervsfremmebestyrelse", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 8, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 4, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 4, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 4, []⟩ .leaf)) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 3, []⟩ .leaf) "34" ⟨"active", 4, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 3, []⟩ .leaf) "38" ⟨"active", 2, []⟩ .leaf) "39" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "2", 2⟩, ⟨"§ 2, stk. 2", "6", 1⟩, ⟨"§ 8", "24", 0⟩, ⟨"§ 8", "29", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "15", 2⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15, stk. 2", "1", 2⟩, ⟨"§ 15, stk. 2", "19", 0⟩, ⟨"§ 15, stk. 2", "34", 0⟩, ⟨"§ 15, stk. 2", "20", 0⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 16, stk. 1", "16", 2⟩, ⟨"§ 16, stk. 2", "16", 3⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 6", "16", 2⟩, ⟨"§ 16, stk. 7", "20", 2⟩, ⟨"§ 16, stk. 7", "16", 1⟩, ⟨"§ 19, stk. 1", "15", 2⟩, ⟨"§ 19, stk. 2", "15", 2⟩, ⟨"§ 19, stk. 3", "15", 2⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 20, stk. 1", "15", 0⟩, ⟨"§ 20, stk. 2", "16", 0⟩, ⟨"§ 23", "17", 3⟩, ⟨"§ 24, stk. 1", "11", 1⟩, ⟨"§ 24, stk. 4", "24", 1⟩, ⟨"§ 27", "15", 0⟩, ⟨"§ 27", "20", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 30, stk. 1", "30", 4⟩, ⟨"§ 30, stk. 4", "29", 0⟩, ⟨"§ 33, stk. 1", "12", 1⟩, ⟨"§ 33, stk. 1", "8", 0⟩, ⟨"§ 33, stk. 2", "12", 1⟩, ⟨"§ 33, stk. 3", "34", 1⟩, ⟨"§ 34, stk. 3", "34", 1⟩, ⟨"§ 34, stk. 3", "34", 2⟩, ⟨"§ 37, stk. 2", "37", 1⟩, ⟨"§ 38, stk. 2", "36", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220135805

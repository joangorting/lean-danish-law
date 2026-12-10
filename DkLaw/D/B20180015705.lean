import DkLaw.Basic

namespace DkLaw.D.B20180015705
open DkLaw

def law : Law :=
  ⟨"B20180015705", "/eli/lta/2018/157", "BEKH",
   "Bekendtgørelse om arbejdsmiljøforhold for besætningsmedlemmer under tjeneste på luftfartøj og for deres arbejdsgivere", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 9, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 8, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 5, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ (.node .leaf "34" ⟨"active", 1, []⟩ .leaf))) "35" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 4, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 10, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "15", 0⟩, ⟨"§ 8, stk. 1", "16", 1⟩, ⟨"§ 8, stk. 2", "18", 1⟩, ⟨"§ 21, stk. 1", "22", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 23, stk. 1", "22", 0⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 23, stk. 4", "23", 2⟩, ⟨"§ 23, stk. 5", "23", 4⟩, ⟨"§ 24, stk. 1", "22", 0⟩, ⟨"§ 33, stk. 1", "5", 0⟩, ⟨"§ 33, stk. 1", "9", 0⟩, ⟨"§ 33, stk. 1", "11", 0⟩, ⟨"§ 33, stk. 1", "17", 0⟩, ⟨"§ 33, stk. 1", "18", 3⟩, ⟨"§ 33, stk. 1", "19", 5⟩, ⟨"§ 33, stk. 1", "19", 9⟩, ⟨"§ 33, stk. 1", "20", 0⟩, ⟨"§ 33, stk. 1", "21", 0⟩, ⟨"§ 33, stk. 1", "22", 2⟩, ⟨"§ 33, stk. 1", "22", 3⟩, ⟨"§ 33, stk. 1", "23", 0⟩, ⟨"§ 33, stk. 1", "28", 0⟩, ⟨"§ 33, stk. 1", "29", 0⟩, ⟨"§ 33, stk. 2", "10", 0⟩, ⟨"§ 34", "31", 0⟩, ⟨"§ 35", "24", 1⟩, ⟨"§ 35", "25", 0⟩, ⟨"§ 35", "27", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180015705

import DkLaw.Basic

namespace DkLaw.D.B20100009305
open DkLaw

def law : Law :=
  ⟨"B20100009305", "/eli/lta/2010/93", "BEKH",
   "Bekendtgørelse om tilskud til opretholdelse af ændret afvanding", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 4, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)) "23" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 1, []⟩ .leaf) "25" ⟨"active", 3, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 2, []⟩ .leaf)))) "28" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 2, []⟩ (.node .leaf "31" ⟨"active", 3, []⟩ .leaf)) "32" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 1, []⟩ .leaf))) "37" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "40" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 2", "29", 0⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 13", "7", 0⟩, ⟨"§ 15, stk. 1", "28", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 17, stk. 5", "17", 2⟩, ⟨"§ 17, stk. 5", "17", 3⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 4", "21", 2⟩, ⟨"§ 23, stk. 1", "28", 3⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 23, stk. 4", "23", 2⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 25, stk. 3", "28", 3⟩, ⟨"§ 26", "23", 0⟩, ⟨"§ 27, stk. 2", "28", 3⟩, ⟨"§ 28, stk. 3", "23", 0⟩, ⟨"§ 28, stk. 3", "28", 2⟩, ⟨"§ 30, stk. 2", "23", 2⟩, ⟨"§ 31, stk. 1", "30", 0⟩, ⟨"§ 31, stk. 1", "13", 0⟩, ⟨"§ 31, stk. 1", "14", 0⟩, ⟨"§ 31, stk. 1", "15", 0⟩, ⟨"§ 31, stk. 1", "16", 0⟩, ⟨"§ 31, stk. 1", "19", 0⟩, ⟨"§ 31, stk. 2", "17", 0⟩, ⟨"§ 31, stk. 2", "18", 0⟩, ⟨"§ 31, stk. 2", "20", 0⟩, ⟨"§ 31, stk. 3", "31", 1⟩, ⟨"§ 31, stk. 3", "31", 2⟩, ⟨"§ 32, stk. 2", "36", 0⟩, ⟨"§ 32, stk. 2", "32", 1⟩, ⟨"§ 32, stk. 3", "32", 1⟩, ⟨"§ 34", "23", 0⟩, ⟨"§ 35", "21", 0⟩, ⟨"§ 37, stk. 3", "37", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100009305

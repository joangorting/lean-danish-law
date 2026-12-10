import DkLaw.Basic

namespace DkLaw.D.B20230097405
open DkLaw

def law : Law :=
  ⟨"B20230097405", "/eli/lta/2023/974", "BEKH",
   "Bekendtgørelse om kompensation til naboer omkring Udrejsecenter Kærshovedgård", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 4, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf)) "31" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 1, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 3, []⟩ .leaf) "39" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 5", "38", 0⟩, ⟨"§ 4, stk. 4", "3", 1⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "3", 2⟩, ⟨"§ 6, stk. 4", "3", 1⟩, ⟨"§ 8, stk. 4", "6", 1⟩, ⟨"§ 8, stk. 4", "38", 0⟩, ⟨"§ 9", "6", 0⟩, ⟨"§ 14", "8", 4⟩, ⟨"§ 16", "15", 0⟩, ⟨"§ 17, stk. 1", "15", 1⟩, ⟨"§ 17, stk. 1", "15", 0⟩, ⟨"§ 17, stk. 2", "15", 0⟩, ⟨"§ 20, stk. 1", "17", 2⟩, ⟨"§ 20, stk. 2", "23", 0⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 4", "20", 2⟩, ⟨"§ 21", "19", 0⟩, ⟨"§ 23", "20", 2⟩, ⟨"§ 26", "12", 0⟩, ⟨"§ 28", "17", 0⟩, ⟨"§ 30", "17", 2⟩, ⟨"§ 31, stk. 2", "31", 1⟩, ⟨"§ 31, stk. 3", "31", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230097405

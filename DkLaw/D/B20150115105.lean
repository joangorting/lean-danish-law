import DkLaw.Basic

namespace DkLaw.D.B20150115105
open DkLaw

def law : Law :=
  ⟨"B20150115105", "/eli/lta/2015/1151", "BEKH",
   "Bekendtgørelse om godkendelse af private tvistløsningsorganer", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 7, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "26" ⟨"active", 5, []⟩ .leaf) "27" ⟨"active", 4, []⟩ (.node .leaf "28" ⟨"active", 1, []⟩ .leaf)))) "29" ⟨"active", 5, []⟩ (.node (.node (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "30" ⟨"active", 5, []⟩ .leaf) "31" ⟨"active", 3, []⟩ (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ .leaf)) "34" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "35" ⟨"active", 4, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf) "37" ⟨"active", 2, []⟩ (.node .leaf "38" ⟨"active", 2, []⟩ .leaf))) "39" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf) "41" ⟨"active", 1, []⟩ (.node (.node .leaf "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 2", "26", 0⟩, ⟨"§ 4, stk. 2", "27", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19, stk. 1", "26", 0⟩, ⟨"§ 19, stk. 1", "27", 0⟩, ⟨"§ 20, stk. 3", "26", 0⟩, ⟨"§ 20, stk. 4", "25", 0⟩, ⟨"§ 20, stk. 4", "27", 0⟩, ⟨"§ 25", "27", 0⟩, ⟨"§ 26, stk. 2", "34", 0⟩, ⟨"§ 26, stk. 5", "26", 4⟩, ⟨"§ 29, stk. 3", "17", 1⟩, ⟨"§ 29, stk. 4", "29", 2⟩, ⟨"§ 29, stk. 4", "29", 3⟩, ⟨"§ 30, stk. 3", "12", 0⟩, ⟨"§ 30, stk. 3", "13", 0⟩, ⟨"§ 30, stk. 3", "14", 0⟩, ⟨"§ 35, stk. 2", "26", 0⟩, ⟨"§ 35, stk. 2", "27", 0⟩, ⟨"§ 35, stk. 2", "35", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150115105
